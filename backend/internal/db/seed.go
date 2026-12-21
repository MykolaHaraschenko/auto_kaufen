package db

import (
	"context"
	"fmt"
	"log/slog"
	"math/rand/v2"
	"strings"
	"time"

	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgxpool"
)

// SeedCar is one demo listing with its daily price history.
type SeedCar struct {
	ID                    string
	Make, Model, Variant  string
	PriceEUR              int
	FirstRegistrationYear int
	MileageKM             int
	Fuel, Transmission    string
	PowerPS               int
	Color, City           string
	ImageURLs             []string
	Description           string
	IsSold                bool
	ListedAt              time.Time
	ConsumptionL100KM     *float64
	DistanceKM            *int
	History               []SeedPrice // oldest first, last = PriceEUR
}

// SeedPrice is one day of history.
type SeedPrice struct {
	Date     time.Time
	PriceEUR int
}

// Constants of the demo data set.
const (
	SeedCount   = 60
	MaxPrice    = 30_000
	HistoryDays = 90
)

type modelSpec struct {
	make, model  string
	variants     []string
	fuel         string
	automaticPct int // chance of automatic gearbox, 0–100
	powerPS      int
	consumption  float64 // 0 for electric
	minPrice     int
	maxPrice     int
}

var catalog = []modelSpec{
	{"VW", "Golf", []string{"1.5 TSI Comfortline", "1.0 eTSI Life", "2.0 TDI Highline"}, "petrol", 50, 130, 5.4, 13_000, 24_000},
	{"VW", "Polo", []string{"1.0 TSI Comfortline", "1.0 MPI Trendline"}, "petrol", 30, 95, 5.0, 9_500, 17_500},
	{"VW", "Passat Variant", []string{"2.0 TDI Business", "2.0 TDI Elegance"}, "diesel", 85, 150, 4.9, 15_000, 27_500},
	{"VW", "ID.3", []string{"Pro", "Pro Performance"}, "electric", 100, 204, 0, 19_000, 28_500},
	{"BMW", "1er", []string{"118i Advantage", "116d Sport Line"}, "petrol", 70, 140, 5.8, 14_500, 25_000},
	{"BMW", "3er", []string{"320d Touring", "318i Limousine"}, "diesel", 90, 190, 4.8, 17_000, 29_900},
	{"BMW", "i3", []string{"120Ah", "94Ah"}, "electric", 100, 170, 0, 13_500, 22_000},
	{"Audi", "A3 Sportback", []string{"35 TFSI", "30 TDI"}, "petrol", 70, 150, 5.6, 16_000, 28_000},
	{"Audi", "A4 Avant", []string{"35 TDI", "40 TDI quattro"}, "diesel", 90, 163, 5.0, 17_500, 29_500},
	{"Audi", "Q2", []string{"30 TFSI", "35 TFSI S line"}, "petrol", 60, 116, 5.9, 18_000, 27_000},
	{"Mercedes-Benz", "A-Klasse", []string{"A 180", "A 200 Progressive"}, "petrol", 80, 136, 5.7, 17_000, 28_500},
	{"Mercedes-Benz", "C-Klasse", []string{"C 220 d T-Modell", "C 200 Avantgarde"}, "diesel", 95, 194, 4.7, 19_000, 29_900},
	{"Mercedes-Benz", "B-Klasse", []string{"B 180", "B 200 d"}, "petrol", 85, 136, 5.9, 15_500, 26_500},
	{"Opel", "Corsa", []string{"1.2 Edition", "1.2 Turbo GS Line"}, "petrol", 20, 100, 5.2, 9_000, 16_500},
	{"Opel", "Astra", []string{"1.2 Turbo Elegance", "1.5 Diesel Business"}, "petrol", 40, 130, 5.5, 11_000, 20_500},
	{"Opel", "Corsa-e", []string{"Elegance", "First Edition"}, "electric", 100, 136, 0, 14_000, 21_000},
	{"Škoda", "Octavia Combi", []string{"2.0 TDI Style", "1.5 TSI Ambition"}, "diesel", 65, 150, 4.6, 14_500, 26_500},
	{"Škoda", "Fabia", []string{"1.0 TSI Ambition", "1.0 MPI Active"}, "petrol", 25, 95, 5.0, 9_500, 16_000},
	{"Škoda", "Superb", []string{"2.0 TDI Combi Style"}, "diesel", 90, 150, 4.9, 18_500, 29_500},
	{"Ford", "Focus", []string{"1.0 EcoBoost Titanium", "1.5 EcoBlue ST-Line"}, "petrol", 35, 125, 5.4, 10_500, 19_500},
	{"Ford", "Fiesta", []string{"1.0 EcoBoost Cool & Connect", "1.0 EcoBoost Titanium"}, "petrol", 20, 100, 5.1, 8_500, 15_500},
	{"Ford", "Kuga", []string{"2.5 PHEV Titanium"}, "hybrid", 100, 225, 1.4, 21_000, 29_900},
	{"Toyota", "Corolla", []string{"1.8 Hybrid Team D", "2.0 Hybrid Lounge"}, "hybrid", 100, 122, 4.4, 16_500, 27_500},
	{"Toyota", "Yaris", []string{"1.5 Hybrid Comfort", "1.5 VVT-i Club"}, "hybrid", 90, 116, 3.9, 12_500, 21_000},
	{"Hyundai", "i30", []string{"1.5 T-GDI Trend", "1.0 T-GDI Select"}, "petrol", 40, 160, 5.6, 11_500, 21_500},
	{"Hyundai", "Kona Elektro", []string{"64 kWh Trend", "39 kWh Select"}, "electric", 100, 204, 0, 17_000, 27_000},
	{"Hyundai", "Tucson", []string{"1.6 T-GDI Hybrid Trend"}, "hybrid", 100, 230, 5.8, 23_000, 29_900},
	{"Tesla", "Model 3", []string{"Standard Range Plus", "Long Range"}, "electric", 100, 325, 0, 22_000, 29_900},
	{"Seat", "Leon", []string{"1.5 TSI FR", "1.0 TSI Style"}, "petrol", 40, 150, 5.5, 12_500, 22_000},
	{"Mazda", "Mazda3", []string{"2.0 Skyactiv-G Selection", "2.0 e-Skyactiv-X"}, "petrol", 50, 122, 5.9, 15_000, 24_500},
}

var cities = []string{
	"10115 Berlin", "20095 Hamburg", "80331 München", "50667 Köln",
	"60311 Frankfurt am Main", "70173 Stuttgart", "40213 Düsseldorf",
	"04109 Leipzig", "01067 Dresden", "30159 Hannover", "90402 Nürnberg",
	"28195 Bremen", "45127 Essen", "44135 Dortmund", "68159 Mannheim",
	"86150 Augsburg", "79098 Freiburg im Breisgau", "48143 Münster",
	"53111 Bonn", "76133 Karlsruhe",
}

var colors = []string{
	"Schwarz", "Weiß", "Reflexsilber", "Mineralgrau", "Dunkelblau",
	"Tornadorot", "Alpinweiß", "Graphitgrau", "Saphirschwarz", "Mondsteingrau",
}

var openers = []string{
	"Scheckheftgepflegtes Fahrzeug aus erster Hand, unfallfrei.",
	"Gepflegtes Fahrzeug aus zweiter Hand, Nichtraucherfahrzeug.",
	"Werkstattgepflegt mit lückenlosem Serviceheft.",
	"Garagenfahrzeug in sehr gutem Zustand, unfallfrei.",
}

var extras = []string{
	"HU/AU neu.", "Winterreifen auf Alufelgen inklusive.",
	"Navigationssystem und Rückfahrkamera.", "Sitzheizung vorne, Klimaautomatik.",
	"Tempomat mit Abstandsassistent (ACC).", "LED-Scheinwerfer, Einparkhilfe vorne und hinten.",
	"Apple CarPlay und Android Auto.", "Zahnriemen kürzlich gewechselt.",
}

func seedID(i int) string { return fmt.Sprintf("c%04d", i+1) }

// GenerateDemoCars builds SeedCount realistic German used cars with a
// history up to `today`. The same `today` always gives the same data.
func GenerateDemoCars(today time.Time) []SeedCar {
	today = time.Date(today.Year(), today.Month(), today.Day(), 0, 0, 0, 0, time.UTC)
	rng := rand.New(rand.NewPCG(42, 2026))
	cars := make([]SeedCar, 0, SeedCount)
	forcedRecentDrops := 0

	for i := range SeedCount {
		spec := catalog[i%len(catalog)]
		id := seedID(i)

		age := 1 + rng.IntN(8) // years
		year := today.Year() - age
		mileage := roundTo(age*(9_000+rng.IntN(9_000))+rng.IntN(5_000), 100)

		// Newer and less driven → closer to the top of the range.
		wear := float64(age)/9*0.7 + float64(min(mileage, 180_000))/180_000*0.3
		price := spec.maxPrice - int(float64(spec.maxPrice-spec.minPrice)*wear)
		price = min(MaxPrice, roundPrice(price+rng.IntN(800)-400))

		transmission := "manual"
		if rng.IntN(100) < spec.automaticPct {
			transmission = "automatic"
		}

		var consumption *float64
		if spec.fuel != "electric" {
			c := spec.consumption + float64(rng.IntN(7)-3)/10
			consumption = &c
		}
		var distance *int
		if rng.IntN(10) > 0 {
			d := 3 + rng.IntN(450)
			distance = &d
		}

		listedAt := today.AddDate(0, 0, -(3 + rng.IntN(120))).
			Add(time.Duration(8+rng.IntN(10)) * time.Hour)

		// Real photos of the model; cars of the same model start at a
		// different photo. The rng call stays so the rest of the data
		// does not change.
		photos := modelPhotos[spec.make+" "+spec.model]
		images := make([]string, min(3+rng.IntN(6), len(photos)))
		for n := range images {
			images[n] = photos[(i/len(catalog)+n)%len(photos)].URL
		}

		desc := []string{openers[rng.IntN(len(openers))]}
		for _, n := range rng.Perm(len(extras))[:2+rng.IntN(3)] {
			desc = append(desc, extras[n])
		}

		// Price story: 0 = stable, 1 = dropped, 2 = rose, 3 = sold.
		story := 0
		switch r := rng.IntN(100); {
		case r < 45:
			story = 1
		case r < 55:
			story = 2
		case r < 65:
			story = 3
		}
		forceRecent := story == 1 && forcedRecentDrops < 12
		if forceRecent {
			forcedRecentDrops++
		}
		history := priceHistory(rng, today, listedAt, price, story, forceRecent)

		cars = append(cars, SeedCar{
			ID: id, Make: spec.make, Model: spec.model,
			Variant:               spec.variants[rng.IntN(len(spec.variants))],
			PriceEUR:              price,
			FirstRegistrationYear: year,
			MileageKM:             mileage,
			Fuel:                  spec.fuel,
			Transmission:          transmission,
			PowerPS:               spec.powerPS,
			Color:                 colors[rng.IntN(len(colors))],
			City:                  cities[rng.IntN(len(cities))],
			ImageURLs:             images,
			Description:           strings.Join(desc, " "),
			IsSold:                story == 3,
			ListedAt:              listedAt,
			ConsumptionL100KM:     consumption,
			DistanceKM:            distance,
			History:               history,
		})
	}
	return cars
}

// priceHistory returns one point per day from the listing day (at most
// HistoryDays back) to today, ending at `current`.
func priceHistory(rng *rand.Rand, today, listedAt time.Time, current, story int, forceRecent bool) []SeedPrice {
	start := today.AddDate(0, 0, -(HistoryDays - 1))
	listedDay := time.Date(listedAt.Year(), listedAt.Month(), listedAt.Day(), 0, 0, 0, 0, time.UTC)
	if listedDay.After(start) {
		start = listedDay
	}
	days := int(today.Sub(start).Hours()/24) + 1

	// changes[day] = price change on that day (new − old).
	changes := map[int]int{}
	switch story {
	case 1, 3:
		for range 1 + rng.IntN(3) {
			changes[1+rng.IntN(max(1, days-1))] -= roundTo(300+rng.IntN(1_200), 100)
		}
		if forceRecent {
			changes[max(1, days-1-rng.IntN(5))] -= roundTo(300+rng.IntN(900), 100)
		}
	case 2:
		changes[1+rng.IntN(max(1, days-1))] += roundTo(200+rng.IntN(600), 100)
	}

	price := current
	for _, delta := range changes {
		price -= delta
	}
	history := make([]SeedPrice, days)
	for d := range days {
		price += changes[d]
		history[d] = SeedPrice{Date: start.AddDate(0, 0, d), PriceEUR: price}
	}
	return history
}

// roundPrice gives dealer-style prices: 18.990.
func roundPrice(p int) int { return max(990, roundTo(p, 100)-10) }

func roundTo(v, step int) int { return (v + step/2) / step * step }

// Seed inserts the demo cars when the cars table is empty, then the demo
// equipment, sellers and promotions where they are still missing.
func Seed(ctx context.Context, pool *pgxpool.Pool, log *slog.Logger) error {
	var n int
	if err := pool.QueryRow(ctx, "SELECT count(*) FROM cars").Scan(&n); err != nil {
		return fmt.Errorf("count cars: %w", err)
	}
	if n > 0 {
		log.Info("seed skipped, cars exist", "count", n)
	} else if err := seedCars(ctx, pool, log); err != nil {
		return err
	}
	// Both also fill a database that was seeded by an older version.
	if err := seedEquipment(ctx, pool, log); err != nil {
		return err
	}
	return seedPromotions(ctx, pool, log)
}

func seedCars(ctx context.Context, pool *pgxpool.Pool, log *slog.Logger) error {
	cars := GenerateDemoCars(time.Now())
	err := pgx.BeginFunc(ctx, pool, func(tx pgx.Tx) error {
		for _, c := range cars {
			if _, err := tx.Exec(ctx, `INSERT INTO cars (
				id, make, model, variant, price_eur, first_registration_year,
				mileage_km, fuel, transmission, power_ps, color, city,
				image_urls, description, is_sold, listed_at,
				consumption_l100km, distance_km)
				VALUES ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10,$11,$12,$13,$14,$15,$16,$17,$18)`,
				c.ID, c.Make, c.Model, c.Variant, c.PriceEUR, c.FirstRegistrationYear,
				c.MileageKM, c.Fuel, c.Transmission, c.PowerPS, c.Color, c.City,
				c.ImageURLs, c.Description, c.IsSold, c.ListedAt,
				c.ConsumptionL100KM, c.DistanceKM); err != nil {
				return fmt.Errorf("insert car %s: %w", c.ID, err)
			}
		}
		var rows [][]any
		for _, c := range cars {
			for _, p := range c.History {
				rows = append(rows, []any{c.ID, p.Date, p.PriceEUR})
			}
		}
		_, err := tx.CopyFrom(ctx, pgx.Identifier{"price_history"},
			[]string{"car_id", "date", "price_eur"}, pgx.CopyFromRows(rows))
		return err
	})
	if err != nil {
		return fmt.Errorf("seed: %w", err)
	}
	log.Info("seeded demo data", "cars", len(cars))
	return nil
}
