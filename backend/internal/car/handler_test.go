package car

import (
	"context"
	"encoding/json"
	"errors"
	"io"
	"log/slog"
	"net/http"
	"net/http/httptest"
	"reflect"
	"strings"
	"testing"
	"time"
)

// fakeStore records the last filter and returns canned data.
type fakeStore struct {
	cars       map[string]Car
	history    []PricePoint
	lastFilter Filter
	lastPage   [2]int
	lastMakes  []string
	equipment  []Equipment
	inquiries  []string
	err        error
}

func (s *fakeStore) Search(_ context.Context, f Filter, page, size int) ([]Car, bool, error) {
	s.lastFilter, s.lastPage = f, [2]int{page, size}
	var out []Car
	for _, c := range s.cars {
		out = append(out, c)
	}
	return out, true, s.err
}

func (s *fakeStore) Count(_ context.Context, f Filter) (int, error) {
	s.lastFilter = f
	return 42, s.err
}

func (s *fakeStore) Get(_ context.Context, id string) (Car, error) {
	if s.err != nil {
		return Car{}, s.err
	}
	c, ok := s.cars[id]
	if !ok {
		return Car{}, ErrNotFound
	}
	return c, nil
}

func (s *fakeStore) Equipment(context.Context, string) ([]Equipment, error) {
	return s.equipment, s.err
}

func (s *fakeStore) CreateInquiry(_ context.Context, carID, message string) error {
	s.inquiries = append(s.inquiries, carID+": "+message)
	return s.err
}

func (s *fakeStore) Exists(_ context.Context, id string) (bool, error) {
	_, ok := s.cars[id]
	return ok, s.err
}

func (s *fakeStore) PriceHistory(context.Context, string) ([]PricePoint, error) {
	return s.history, s.err
}

func (s *fakeStore) Makes(context.Context) ([]string, error) { return []string{"Audi", "VW"}, s.err }

func (s *fakeStore) Models(_ context.Context, makes []string) ([]string, error) {
	s.lastMakes = makes
	return nil, s.err
}

func (s *fakeStore) Ping(context.Context) error { return s.err }

var golf = Car{
	ID: "c0001", Make: "VW", Model: "Golf", Variant: "1.5 TSI",
	PriceEUR: 18990, FirstRegistrationYear: 2019, MileageKM: 85000,
	Fuel: "petrol", Transmission: "automatic", PowerPS: 130,
	ImageURLs: []string{"https://example.org/1.jpg"},
	ListedAt:  time.Date(2026, 12, 1, 10, 0, 0, 0, time.UTC),
}

func serve(t *testing.T, store *fakeStore, target string) (*httptest.ResponseRecorder, map[string]any) {
	t.Helper()
	mux := http.NewServeMux()
	NewHandler(NewService(store), slog.New(slog.NewTextHandler(io.Discard, nil))).Register(mux)
	rec := httptest.NewRecorder()
	mux.ServeHTTP(rec, httptest.NewRequest(http.MethodGet, target, nil))
	var body map[string]any
	_ = json.Unmarshal(rec.Body.Bytes(), &body)
	return rec, body
}

func TestSearchParsesAllParameters(t *testing.T) {
	store := &fakeStore{cars: map[string]Car{golf.ID: golf}}
	rec, body := serve(t, store, "/api/v1/cars?q=golf&make=VW&make=BMW&model=Golf"+
		"&price_min=1000&price_max=20000&year_min=2015&year_max=2022&mileage_max=150000"+
		"&fuel=petrol&fuel=hybrid&transmission=automatic&sort=price_asc&page=2&page_size=10")

	if rec.Code != http.StatusOK {
		t.Fatalf("status %d: %s", rec.Code, rec.Body)
	}
	want := Filter{
		Q: "golf", Makes: []string{"VW", "BMW"}, Models: []string{"Golf"},
		PriceMin: ptr(1000), PriceMax: ptr(20000), YearMin: ptr(2015), YearMax: ptr(2022),
		MileageMax: ptr(150000), Fuels: []string{"petrol", "hybrid"},
		Transmission: "automatic", Sort: "price_asc",
	}
	if !reflect.DeepEqual(store.lastFilter, want) {
		t.Errorf("filter = %+v", store.lastFilter)
	}
	if store.lastPage != [2]int{2, 10} {
		t.Errorf("page = %v", store.lastPage)
	}
	if body["total"] != 42.0 || body["page"] != 2.0 || body["has_more"] != true {
		t.Errorf("body = %v", body)
	}
	if got := rec.Header().Get("Content-Type"); !strings.HasPrefix(got, "application/json") {
		t.Errorf("content type %q", got)
	}
}

func TestSearchDefaults(t *testing.T) {
	store := &fakeStore{}
	rec, body := serve(t, store, "/api/v1/cars")
	if rec.Code != http.StatusOK {
		t.Fatalf("status %d", rec.Code)
	}
	if store.lastPage != [2]int{1, DefaultPageSize} || store.lastFilter.Sort != "newest" {
		t.Errorf("defaults: page %v sort %q", store.lastPage, store.lastFilter.Sort)
	}
	if items, ok := body["items"].([]any); !ok || len(items) != 0 {
		t.Errorf("items must be [] not null: %v", body["items"])
	}
}

func TestSearchRejectsBadInput(t *testing.T) {
	for _, q := range []string{
		"fuel=steam", "transmission=cvt", "sort=random", "price_min=abc",
		"page=0", "page_size=500", "mileage_max=-1",
	} {
		rec, body := serve(t, &fakeStore{}, "/api/v1/cars?"+q)
		if rec.Code != http.StatusBadRequest || body["error"] == nil {
			t.Errorf("%s: status %d body %v", q, rec.Code, body)
		}
	}
}

func TestCount(t *testing.T) {
	store := &fakeStore{}
	rec, body := serve(t, store, "/api/v1/cars/count?make=Audi")
	if rec.Code != http.StatusOK || body["count"] != 42.0 {
		t.Fatalf("status %d body %v", rec.Code, body)
	}
	if !reflect.DeepEqual(store.lastFilter.Makes, []string{"Audi"}) {
		t.Errorf("makes = %v", store.lastFilter.Makes)
	}
}

func TestGetCarJSONMatchesAppDTO(t *testing.T) {
	prev := 19990
	c := golf
	c.PreviousPriceEUR = &prev
	rec, body := serve(t, &fakeStore{cars: map[string]Car{c.ID: c}}, "/api/v1/cars/c0001")
	if rec.Code != http.StatusOK {
		t.Fatalf("status %d", rec.Code)
	}
	for _, key := range []string{
		"id", "make", "model", "variant", "price_eur", "previous_price_eur",
		"first_registration_year", "mileage_km", "fuel", "transmission",
		"power_ps", "color", "city", "image_urls", "description", "is_sold",
		"listed_at", "consumption_l100km", "distance_km", "seller_type",
		"seller_phone", "equipment",
	} {
		if _, ok := body[key]; !ok {
			t.Errorf("missing key %q", key)
		}
	}
	if body["listed_at"] != "2026-12-01T10:00:00Z" {
		t.Errorf("listed_at = %v (want RFC3339)", body["listed_at"])
	}
	if body["consumption_l100km"] != nil || body["previous_price_eur"] != 19990.0 {
		t.Errorf("nullable fields: %v %v", body["consumption_l100km"], body["previous_price_eur"])
	}
}

func TestGetCarEquipment(t *testing.T) {
	store := &fakeStore{cars: map[string]Car{golf.ID: golf}}
	_, body := serve(t, store, "/api/v1/cars/c0001")
	if items, ok := body["equipment"].([]any); !ok || len(items) != 0 {
		t.Errorf("equipment must be [] not null: %v", body["equipment"])
	}

	store.equipment = []Equipment{{ID: "tempomat", Category: "comfort", Group: "Fahren & Parken", Name: "Tempomat"}}
	_, body = serve(t, store, "/api/v1/cars/c0001")
	want := []any{map[string]any{
		"id": "tempomat", "category": "comfort", "group": "Fahren & Parken", "name": "Tempomat",
	}}
	if !reflect.DeepEqual(body["equipment"], want) {
		t.Errorf("equipment = %v", body["equipment"])
	}
}

func TestCreateInquiry(t *testing.T) {
	sold := golf
	sold.ID, sold.IsSold = "c0002", true
	store := &fakeStore{cars: map[string]Car{golf.ID: golf, sold.ID: sold}}
	mux := http.NewServeMux()
	NewHandler(NewService(store), slog.New(slog.NewTextHandler(io.Discard, nil))).Register(mux)

	for _, tc := range []struct {
		id, body string
		want     int
	}{
		{"c0001", `{"message":"  Noch da? "}`, http.StatusNoContent},
		{"c0001", `{"message":"   "}`, http.StatusBadRequest},
		{"c0001", `{"message":"` + strings.Repeat("ä", MaxMessageLength+1) + `"}`, http.StatusBadRequest},
		{"c0001", `nope`, http.StatusBadRequest},
		{"c0002", `{"message":"Hallo"}`, http.StatusConflict},
		{"c9999", `{"message":"Hallo"}`, http.StatusNotFound},
	} {
		rec := httptest.NewRecorder()
		mux.ServeHTTP(rec, httptest.NewRequest(http.MethodPost,
			"/api/v1/cars/"+tc.id+"/inquiries", strings.NewReader(tc.body)))
		if rec.Code != tc.want {
			t.Errorf("%s %.30s: status %d, want %d", tc.id, tc.body, rec.Code, tc.want)
		}
	}
	if !reflect.DeepEqual(store.inquiries, []string{"c0001: Noch da?"}) {
		t.Errorf("stored = %q", store.inquiries)
	}
}

func TestGetCarNotFound(t *testing.T) {
	rec, _ := serve(t, &fakeStore{}, "/api/v1/cars/nope")
	if rec.Code != http.StatusNotFound {
		t.Fatalf("status %d", rec.Code)
	}
}

func TestPriceHistory(t *testing.T) {
	store := &fakeStore{
		cars: map[string]Car{golf.ID: golf},
		history: []PricePoint{
			{Date: Date{time.Date(2026, 11, 1, 0, 0, 0, 0, time.UTC)}, PriceEUR: 20190},
			{Date: Date{time.Date(2026, 11, 2, 0, 0, 0, 0, time.UTC)}, PriceEUR: 18990},
		},
	}
	mux := http.NewServeMux()
	NewHandler(NewService(store), slog.New(slog.NewTextHandler(io.Discard, nil))).Register(mux)
	rec := httptest.NewRecorder()
	mux.ServeHTTP(rec, httptest.NewRequest(http.MethodGet, "/api/v1/cars/c0001/price-history", nil))
	want := `[{"date":"2026-11-01","price_eur":20190},{"date":"2026-11-02","price_eur":18990}]`
	if rec.Code != http.StatusOK || strings.TrimSpace(rec.Body.String()) != want {
		t.Fatalf("status %d body %s", rec.Code, rec.Body)
	}

	rec, _ = serve(t, store, "/api/v1/cars/missing/price-history")
	if rec.Code != http.StatusNotFound {
		t.Errorf("missing car: status %d", rec.Code)
	}
}

func TestMakesAndModels(t *testing.T) {
	store := &fakeStore{}
	mux := http.NewServeMux()
	NewHandler(NewService(store), slog.New(slog.NewTextHandler(io.Discard, nil))).Register(mux)

	rec := httptest.NewRecorder()
	mux.ServeHTTP(rec, httptest.NewRequest(http.MethodGet, "/api/v1/makes", nil))
	if strings.TrimSpace(rec.Body.String()) != `["Audi","VW"]` {
		t.Errorf("makes = %s", rec.Body)
	}

	rec = httptest.NewRecorder()
	mux.ServeHTTP(rec, httptest.NewRequest(http.MethodGet, "/api/v1/models?make=VW&make=Audi", nil))
	if strings.TrimSpace(rec.Body.String()) != `[]` {
		t.Errorf("models must be [] not null: %s", rec.Body)
	}
	if !reflect.DeepEqual(store.lastMakes, []string{"VW", "Audi"}) {
		t.Errorf("makes passed = %v", store.lastMakes)
	}
}

func TestStoreErrorIs500AndHealth(t *testing.T) {
	store := &fakeStore{err: errors.New("db down")}
	if rec, _ := serve(t, store, "/api/v1/cars"); rec.Code != http.StatusInternalServerError {
		t.Errorf("search: status %d", rec.Code)
	}
	if rec, _ := serve(t, store, "/healthz"); rec.Code != http.StatusServiceUnavailable {
		t.Errorf("healthz down: status %d", rec.Code)
	}
	if rec, body := serve(t, &fakeStore{}, "/healthz"); rec.Code != http.StatusOK || body["status"] != "ok" {
		t.Errorf("healthz up: status %d", rec.Code)
	}
}
