// Package promotion serves the campaigns shown as circles above the
// search results and as full-screen stories.
package promotion

import (
	"context"
	"fmt"
	"log/slog"
	"net/http"

	"github.com/autofinder/backend/internal/car"
	"github.com/autofinder/backend/internal/httpx"
	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgxpool"
)

// Promotion is one circle and its story page.
type Promotion struct {
	ID          string    `json:"id"`
	Title       string    `json:"title"`
	Subtitle    string    `json:"subtitle"`
	Badge       string    `json:"badge"`
	Headline    string    `json:"headline"`
	CircleBadge string    `json:"circle_badge"`
	Icon        string    `json:"icon"`   // empty: show the car photo
	Accent      string    `json:"accent"` // red | green | neutral
	CarLabel    string    `json:"car_label"`
	Benefits    []Benefit `json:"benefits"`
	// Car is null when there is no featured car or it is sold.
	Car   *car.Car `json:"car"`
	CarID *string  `json:"-"`
}

// Benefit is one of the short facts under the featured car.
type Benefit struct {
	Icon      string `json:"icon"`
	Text      string `json:"text"`
	Highlight bool   `json:"highlight"` // green instead of white
}

// Store reads the promotions; Cars reads the featured cars.
type (
	Store interface {
		Active(ctx context.Context) ([]Promotion, error)
	}
	Cars interface {
		ByIDs(ctx context.Context, ids []string) (map[string]car.Car, error)
	}
)

// Repository reads promotions from PostgreSQL.
type Repository struct {
	pool *pgxpool.Pool
}

// NewRepository wraps a connection pool.
func NewRepository(pool *pgxpool.Pool) *Repository {
	return &Repository{pool: pool}
}

// Active returns the active promotions in display order, without cars.
func (r *Repository) Active(ctx context.Context) ([]Promotion, error) {
	rows, err := r.pool.Query(ctx, `
		SELECT id, title, subtitle, badge, headline, circle_badge, icon,
			accent, car_label, benefits, car_id
		FROM promotions WHERE is_active ORDER BY position, id`)
	if err != nil {
		return nil, fmt.Errorf("promotions: %w", err)
	}
	list, err := pgx.CollectRows(rows, func(row pgx.CollectableRow) (Promotion, error) {
		var p Promotion
		err := row.Scan(&p.ID, &p.Title, &p.Subtitle, &p.Badge, &p.Headline,
			&p.CircleBadge, &p.Icon, &p.Accent, &p.CarLabel, &p.Benefits, &p.CarID)
		return p, err
	})
	if err != nil {
		return nil, fmt.Errorf("scan promotions: %w", err)
	}
	return list, nil
}

// Service joins promotions with their featured cars.
type Service struct {
	store Store
	cars  Cars
}

// NewService creates the service.
func NewService(store Store, cars Cars) *Service {
	return &Service{store: store, cars: cars}
}

// List returns all active promotions. Sold cars are left out.
func (s *Service) List(ctx context.Context) ([]Promotion, error) {
	list, err := s.store.Active(ctx)
	if err != nil {
		return nil, err
	}
	ids := []string{}
	for _, p := range list {
		if p.CarID != nil {
			ids = append(ids, *p.CarID)
		}
	}
	cars, err := s.cars.ByIDs(ctx, ids)
	if err != nil {
		return nil, err
	}
	out := make([]Promotion, 0, len(list))
	for _, p := range list {
		if p.CarID != nil {
			if c, ok := cars[*p.CarID]; ok && !c.IsSold {
				p.Car = &c
			}
		}
		if p.Benefits == nil {
			p.Benefits = []Benefit{}
		}
		out = append(out, p)
	}
	return out, nil
}

// Handler exposes the service over HTTP.
type Handler struct {
	svc *Service
	log *slog.Logger
}

// NewHandler creates the HTTP handler.
func NewHandler(svc *Service, log *slog.Logger) *Handler {
	return &Handler{svc: svc, log: log}
}

// Register adds the route.
func (h *Handler) Register(mux *http.ServeMux) {
	mux.HandleFunc("GET /api/v1/promotions", h.list)
}

func (h *Handler) list(w http.ResponseWriter, r *http.Request) {
	list, err := h.svc.List(r.Context())
	if err != nil {
		h.log.ErrorContext(r.Context(), "request failed", "path", r.URL.Path, "err", err)
		httpx.WriteJSON(w, http.StatusInternalServerError, httpx.ErrorBody{Error: "internal error"})
		return
	}
	httpx.WriteJSON(w, http.StatusOK, list)
}
