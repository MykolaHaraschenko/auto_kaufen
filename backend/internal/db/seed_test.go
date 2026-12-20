package db

import (
	"reflect"
	"strings"
	"testing"
	"time"
)

func TestGenerateDemoCars(t *testing.T) {
	today := time.Date(2026, 12, 20, 15, 0, 0, 0, time.UTC)
	cars := GenerateDemoCars(today)

	if len(cars) != SeedCount {
		t.Fatalf("got %d cars", len(cars))
	}
	makes := map[string]bool{}
	var sold, dropsLastWeek int
	ids := map[string]bool{}

	for _, c := range cars {
		if ids[c.ID] {
			t.Errorf("duplicate id %s", c.ID)
		}
		ids[c.ID] = true
		makes[c.Make] = true

		if c.PriceEUR <= 0 || c.PriceEUR > MaxPrice {
			t.Errorf("%s: price %d", c.ID, c.PriceEUR)
		}
		if (c.Fuel == "electric") != (c.ConsumptionL100KM == nil) {
			t.Errorf("%s: consumption must be nil exactly for electric", c.ID)
		}
		if len(c.ImageURLs) < 3 {
			t.Errorf("%s: %d images", c.ID, len(c.ImageURLs))
		}
		if c.IsSold {
			sold++
		}

		h := c.History
		if len(h) == 0 || len(h) > HistoryDays {
			t.Fatalf("%s: %d history days", c.ID, len(h))
		}
		last := h[len(h)-1]
		if !last.Date.Equal(time.Date(2026, 12, 20, 0, 0, 0, 0, time.UTC)) || last.PriceEUR != c.PriceEUR {
			t.Errorf("%s: history must end today at the current price, got %v", c.ID, last)
		}
		for i := 1; i < len(h); i++ {
			if h[i].Date.Sub(h[i-1].Date) != 24*time.Hour {
				t.Errorf("%s: history not daily at %d", c.ID, i)
			}
			if h[i].PriceEUR <= 0 {
				t.Errorf("%s: non-positive price", c.ID)
			}
		}
		if len(h) > 7 && h[len(h)-8].PriceEUR > c.PriceEUR {
			dropsLastWeek++
		}
	}

	for _, m := range []string{"VW", "BMW", "Audi", "Mercedes-Benz", "Opel", "Škoda", "Ford", "Toyota", "Hyundai", "Tesla"} {
		if !makes[m] {
			t.Errorf("make %s missing", m)
		}
	}
	if sold == 0 {
		t.Error("expected some sold cars")
	}
	if dropsLastWeek < 5 {
		t.Errorf("only %d cars with a drop in the last 7 days", dropsLastWeek)
	}
}

func TestGenerateDemoCarsIsDeterministic(t *testing.T) {
	today := time.Date(2026, 12, 20, 0, 0, 0, 0, time.UTC)
	if !reflect.DeepEqual(GenerateDemoCars(today), GenerateDemoCars(today)) {
		t.Fatal("same day must give the same data")
	}
}

func TestModelPhotos(t *testing.T) {
	for _, spec := range catalog {
		key := spec.make + " " + spec.model
		photos := modelPhotos[key]
		if len(photos) < 3 {
			t.Errorf("%s: %d photos, want at least 3", key, len(photos))
		}
		for _, p := range photos {
			if !strings.HasPrefix(p.URL, "https://upload.wikimedia.org/wikipedia/commons/") {
				t.Errorf("%s: photo not from Wikimedia Commons: %s", key, p.URL)
			}
			if !strings.HasPrefix(p.FilePage, "https://commons.wikimedia.org/wiki/File:") || p.Author == "" || p.License == "" {
				t.Errorf("%s: incomplete credit for %s", key, p.URL)
			}
		}
	}
	if len(modelPhotos) != len(catalog) {
		t.Errorf("%d photo sets for %d catalog models", len(modelPhotos), len(catalog))
	}
}

func TestDemoCarsUseModelPhotos(t *testing.T) {
	cars := GenerateDemoCars(time.Date(2026, 12, 20, 0, 0, 0, 0, time.UTC))
	for _, c := range cars {
		valid := map[string]bool{}
		for _, p := range modelPhotos[c.Make+" "+c.Model] {
			valid[p.URL] = true
		}
		seen := map[string]bool{}
		for _, u := range c.ImageURLs {
			if !valid[u] {
				t.Errorf("%s (%s %s): photo of another model: %s", c.ID, c.Make, c.Model, u)
			}
			if seen[u] {
				t.Errorf("%s: duplicate photo %s", c.ID, u)
			}
			seen[u] = true
		}
	}
}
