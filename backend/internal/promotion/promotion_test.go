package promotion

import (
	"context"
	"encoding/json"
	"errors"
	"io"
	"log/slog"
	"net/http"
	"net/http/httptest"
	"strings"
	"testing"

	"github.com/autofinder/backend/internal/car"
)

type fake struct {
	list []Promotion
	cars map[string]car.Car
	err  error
}

func (f fake) Active(context.Context) ([]Promotion, error) { return f.list, f.err }

func (f fake) ByIDs(context.Context, []string) (map[string]car.Car, error) { return f.cars, nil }

func get(f fake) *httptest.ResponseRecorder {
	mux := http.NewServeMux()
	NewHandler(NewService(f, f), slog.New(slog.NewTextHandler(io.Discard, nil))).Register(mux)
	rec := httptest.NewRecorder()
	mux.ServeHTTP(rec, httptest.NewRequest(http.MethodGet, "/api/v1/promotions", nil))
	return rec
}

func TestListJoinsAvailableCars(t *testing.T) {
	ok, sold, gone := "c1", "c2", "c3"
	rec := get(fake{
		list: []Promotion{
			{ID: "a", CarID: &ok, Benefits: []Benefit{{Icon: "sell", Text: "Rabatt"}}},
			{ID: "b", CarID: &sold}, {ID: "c", CarID: &gone}, {ID: "d"},
		},
		cars: map[string]car.Car{"c1": {ID: "c1"}, "c2": {ID: "c2", IsSold: true}},
	})
	var body []struct {
		ID       string
		Benefits []Benefit
		Car      *struct{ ID string }
	}
	if err := json.Unmarshal(rec.Body.Bytes(), &body); err != nil {
		t.Fatal(err)
	}
	if rec.Code != http.StatusOK || len(body) != 4 {
		t.Fatalf("status %d, body %s", rec.Code, rec.Body)
	}
	if body[0].Car == nil || body[0].Car.ID != "c1" || body[0].Benefits[0].Text != "Rabatt" {
		t.Errorf("first = %+v", body[0])
	}
	for _, p := range body[1:] {
		if p.Car != nil || p.Benefits == nil {
			t.Errorf("%s: car %v, benefits %v", p.ID, p.Car, p.Benefits)
		}
	}
}

func TestListEmptyAndError(t *testing.T) {
	if rec := get(fake{}); strings.TrimSpace(rec.Body.String()) != "[]" {
		t.Errorf("empty list = %s", rec.Body)
	}
	if rec := get(fake{err: errors.New("db down")}); rec.Code != http.StatusInternalServerError {
		t.Errorf("status %d", rec.Code)
	}
}
