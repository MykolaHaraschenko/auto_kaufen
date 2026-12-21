package db

import (
	"context"
	"errors"
	"fmt"
	"log/slog"

	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgxpool"
)

type seedPromotion struct {
	id, title, subtitle, badge, headline string
	circleBadge, icon, accent, carLabel  string
	carWhere                             string // which demo cars fit
}

var demoPromotions = []seedPromotion{
	{
		id: "deals-des-tages", title: "Deals des Tages",
		subtitle: "Geprüfte Angebote · Bis 31.12.", badge: "Top-Aktion",
		headline:    "Starke Vorteile auf geprüfte Gebrauchtwagen",
		circleBadge: "Top", icon: "percent", accent: "red",
		carLabel: "−15 % Deal", carWhere: "c.fuel = 'petrol'",
	},
	{
		id: "preisknaller", title: "Preisknaller",
		subtitle: "Stark reduziert · Limitiert", badge: "Bis −15 %",
		headline:    "Deutliche Preissenkungen diese Woche",
		circleBadge: "−15 %", accent: "green",
		carLabel: "−15 % Preisdrop", carWhere: "TRUE",
	},
	{
		id: "leasing", title: "0 % Leasing",
		subtitle: "Ohne Anzahlung · Flexibel", badge: "0 % Zinsen",
		headline: "Monatlich planen ohne Zinsaufschlag", accent: "red",
		carLabel: "0 % Leasing", carWhere: "c.make IN ('Škoda', 'VW', 'Seat')",
	},
	{
		id: "winter-paket", title: "Winter-Paket",
		subtitle: "Saison-Vorteil · Inklusive", badge: "Winter-Check",
		headline: "Startklar für die kalte Jahreszeit", accent: "red",
		carLabel: "Winter-Paket",
		carWhere: `EXISTS (SELECT 1 FROM car_equipment ce
			WHERE ce.car_id = c.id AND ce.equipment_id = 'sitzheizung-vorn')`,
	},
	{
		id: "e-auto-bonus", title: "E-Auto Bonus",
		subtitle: "Elektro & Hybrid · Sofort", badge: "E-Mobilität",
		headline: "Günstig elektrisch einsteigen", accent: "neutral",
		carLabel: "E-Bonus", carWhere: "c.fuel IN ('electric', 'hybrid')",
	},
}

const demoBenefits = `[
	{"icon": "sell", "text": "Bis −1.500 € Rabatt", "highlight": false},
	{"icon": "account_balance", "text": "0 % Finanzierung", "highlight": false},
	{"icon": "ac_unit", "text": "Inkl. Winter-Paket", "highlight": false},
	{"icon": "verified", "text": "Sofort verfügbar", "highlight": true}
]`

// seedPromotions adds the demo promotions when there are none. Each one
// features the unsold car with the biggest price drop this week that fits
// and is not featured yet.
func seedPromotions(ctx context.Context, pool *pgxpool.Pool, log *slog.Logger) error {
	var n int
	if err := pool.QueryRow(ctx, "SELECT count(*) FROM promotions").Scan(&n); err != nil {
		return fmt.Errorf("count promotions: %w", err)
	}
	if n > 0 {
		return nil
	}
	err := pgx.BeginFunc(ctx, pool, func(tx pgx.Tx) error {
		used := []string{}
		for i, p := range demoPromotions {
			var carID *string
			err := tx.QueryRow(ctx, `
				SELECT c.id FROM cars c
				LEFT JOIN LATERAL (
					SELECT ph.price_eur FROM price_history ph
					WHERE ph.car_id = c.id AND ph.date <= CURRENT_DATE - 7
					ORDER BY ph.date DESC LIMIT 1
				) prev ON TRUE
				WHERE NOT c.is_sold AND c.id <> ALL($1) AND `+p.carWhere+`
				ORDER BY COALESCE(prev.price_eur - c.price_eur, 0) DESC, c.id
				LIMIT 1`, used).Scan(&carID)
			if err != nil && !errors.Is(err, pgx.ErrNoRows) {
				return err
			}
			if carID != nil {
				used = append(used, *carID)
			}
			if _, err := tx.Exec(ctx, `INSERT INTO promotions (
				id, title, subtitle, badge, headline, circle_badge, icon,
				accent, car_label, benefits, car_id, position)
				VALUES ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10::jsonb,$11,$12)`,
				p.id, p.title, p.subtitle, p.badge, p.headline, p.circleBadge,
				p.icon, p.accent, p.carLabel, demoBenefits, carID, i+1); err != nil {
				return fmt.Errorf("insert %s: %w", p.id, err)
			}
		}
		return nil
	})
	if err != nil {
		return fmt.Errorf("seed promotions: %w", err)
	}
	log.Info("seeded demo promotions", "count", len(demoPromotions))
	return nil
}
