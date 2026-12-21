package car

import (
	"encoding/json"
	"errors"
	"fmt"
	"log/slog"
	"net/http"
	"net/url"
	"slices"
	"strconv"

	"github.com/autofinder/backend/internal/httpx"
)

// Handler exposes the service over HTTP.
type Handler struct {
	svc *Service
	log *slog.Logger
}

// NewHandler creates the HTTP handlers.
func NewHandler(svc *Service, log *slog.Logger) *Handler {
	return &Handler{svc: svc, log: log}
}

// Register adds all routes (Go 1.22 method + wildcard patterns).
func (h *Handler) Register(mux *http.ServeMux) {
	mux.HandleFunc("GET /api/v1/cars", h.search)
	mux.HandleFunc("GET /api/v1/cars/count", h.count)
	mux.HandleFunc("GET /api/v1/cars/{id}", h.get)
	mux.HandleFunc("GET /api/v1/cars/{id}/price-history", h.priceHistory)
	mux.HandleFunc("POST /api/v1/cars/{id}/inquiries", h.createInquiry)
	mux.HandleFunc("GET /api/v1/makes", h.makes)
	mux.HandleFunc("GET /api/v1/models", h.models)
	mux.HandleFunc("GET /healthz", h.health)
}

func (h *Handler) search(w http.ResponseWriter, r *http.Request) {
	q := r.URL.Query()
	f, err := parseFilter(q)
	if err != nil {
		h.badRequest(w, err)
		return
	}
	page, err := intParam(q, "page", 1, 1, 1_000_000)
	if err != nil {
		h.badRequest(w, err)
		return
	}
	size, err := intParam(q, "page_size", DefaultPageSize, 1, MaxPageSize)
	if err != nil {
		h.badRequest(w, err)
		return
	}
	res, err := h.svc.Search(r.Context(), f, page, size)
	h.respond(w, r, res, err)
}

func (h *Handler) count(w http.ResponseWriter, r *http.Request) {
	f, err := parseFilter(r.URL.Query())
	if err != nil {
		h.badRequest(w, err)
		return
	}
	n, err := h.svc.Count(r.Context(), f)
	h.respond(w, r, map[string]int{"count": n}, err)
}

func (h *Handler) get(w http.ResponseWriter, r *http.Request) {
	c, err := h.svc.Get(r.Context(), r.PathValue("id"))
	h.respond(w, r, c, err)
}

func (h *Handler) priceHistory(w http.ResponseWriter, r *http.Request) {
	points, err := h.svc.PriceHistory(r.Context(), r.PathValue("id"))
	h.respond(w, r, points, err)
}

// createInquiry stores a message to the seller («Auto anfragen»).
func (h *Handler) createInquiry(w http.ResponseWriter, r *http.Request) {
	var body struct {
		Message string `json:"message"`
	}
	r.Body = http.MaxBytesReader(w, r.Body, 16<<10)
	if err := json.NewDecoder(r.Body).Decode(&body); err != nil {
		h.badRequest(w, errors.New("invalid JSON body"))
		return
	}
	err := h.svc.CreateInquiry(r.Context(), r.PathValue("id"), body.Message)
	switch {
	case errors.Is(err, ErrInvalidMessage):
		h.badRequest(w, err)
	case errors.Is(err, ErrSold):
		httpx.WriteJSON(w, http.StatusConflict, httpx.ErrorBody{Error: err.Error()})
	case err != nil:
		h.respond(w, r, nil, err)
	default:
		w.WriteHeader(http.StatusNoContent)
	}
}

func (h *Handler) makes(w http.ResponseWriter, r *http.Request) {
	makes, err := h.svc.Makes(r.Context())
	h.respond(w, r, makes, err)
}

func (h *Handler) models(w http.ResponseWriter, r *http.Request) {
	models, err := h.svc.Models(r.Context(), r.URL.Query()["make"])
	h.respond(w, r, models, err)
}

func (h *Handler) health(w http.ResponseWriter, r *http.Request) {
	if err := h.svc.Healthy(r.Context()); err != nil {
		h.log.ErrorContext(r.Context(), "health check failed", "err", err)
		httpx.WriteJSON(w, http.StatusServiceUnavailable, map[string]string{"status": "unavailable"})
		return
	}
	httpx.WriteJSON(w, http.StatusOK, map[string]string{"status": "ok"})
}

// respond writes v, or maps err to 404 / 500.
func (h *Handler) respond(w http.ResponseWriter, r *http.Request, v any, err error) {
	switch {
	case errors.Is(err, ErrNotFound):
		httpx.WriteJSON(w, http.StatusNotFound, httpx.ErrorBody{Error: "not found"})
	case err != nil:
		h.log.ErrorContext(r.Context(), "request failed",
			"path", r.URL.Path, "err", err)
		httpx.WriteJSON(w, http.StatusInternalServerError, httpx.ErrorBody{Error: "internal error"})
	default:
		httpx.WriteJSON(w, http.StatusOK, v)
	}
}

func (h *Handler) badRequest(w http.ResponseWriter, err error) {
	httpx.WriteJSON(w, http.StatusBadRequest, httpx.ErrorBody{Error: err.Error()})
}

// parseFilter reads the search parameters shared by /cars and /cars/count.
func parseFilter(q url.Values) (Filter, error) {
	f := Filter{
		Q:      q.Get("q"),
		Makes:  q["make"],
		Models: q["model"],
		Fuels:  q["fuel"],
		Sort:   q.Get("sort"),
	}
	for _, fuel := range f.Fuels {
		if !slices.Contains(Fuels, fuel) {
			return Filter{}, fmt.Errorf("invalid fuel %q", fuel)
		}
	}
	if t := q.Get("transmission"); t != "" {
		if !slices.Contains(Transmissions, t) {
			return Filter{}, fmt.Errorf("invalid transmission %q", t)
		}
		f.Transmission = t
	}
	if f.Sort == "" {
		f.Sort = "newest"
	} else if !slices.Contains(Sorts, f.Sort) {
		return Filter{}, fmt.Errorf("invalid sort %q", f.Sort)
	}
	var err error
	for _, p := range []struct {
		name string
		dst  **int
	}{
		{"price_min", &f.PriceMin},
		{"price_max", &f.PriceMax},
		{"year_min", &f.YearMin},
		{"year_max", &f.YearMax},
		{"mileage_max", &f.MileageMax},
	} {
		if *p.dst, err = optionalInt(q, p.name); err != nil {
			return Filter{}, err
		}
	}
	return f, nil
}

func optionalInt(q url.Values, name string) (*int, error) {
	s := q.Get(name)
	if s == "" {
		return nil, nil
	}
	n, err := strconv.Atoi(s)
	if err != nil || n < 0 {
		return nil, fmt.Errorf("invalid %s %q", name, s)
	}
	return &n, nil
}

func intParam(q url.Values, name string, def, lo, hi int) (int, error) {
	s := q.Get(name)
	if s == "" {
		return def, nil
	}
	n, err := strconv.Atoi(s)
	if err != nil || n < lo || n > hi {
		return 0, fmt.Errorf("invalid %s %q (allowed %d–%d)", name, s, lo, hi)
	}
	return n, nil
}
