package db

import (
	"reflect"
	"regexp"
	"slices"
	"testing"
	"time"
)

func demoCars() []demoCar {
	var out []demoCar
	for _, c := range GenerateDemoCars(time.Date(2026, 12, 20, 0, 0, 0, 0, time.UTC)) {
		out = append(out, demoCar{
			ID: c.ID, Make: c.Make, Fuel: c.Fuel, Transmission: c.Transmission,
			City: c.City, Description: c.Description,
		})
	}
	return out
}

func catalogIDs(t *testing.T) []string {
	t.Helper()
	sql, err := migrations.ReadFile("migrations/002_equipment.sql")
	if err != nil {
		t.Fatal(err)
	}
	var ids []string
	for _, m := range regexp.MustCompile(`(?m)^    \('([^']+)', '`).FindAllSubmatch(sql, -1) {
		ids = append(ids, string(m[1]))
	}
	return ids
}

func TestDemoEquipment(t *testing.T) {
	catalog := catalogIDs(t)
	if len(catalog) != 111 {
		t.Fatalf("catalog has %d items, want 111", len(catalog))
	}
	seen := map[string]bool{}
	for _, c := range demoCars() {
		items := demoEquipment(c)
		if !reflect.DeepEqual(items, demoEquipment(c)) {
			t.Errorf("%s: not deterministic", c.ID)
		}
		if len(items) < 40 {
			t.Errorf("%s: only %d items", c.ID, len(items))
		}
		for _, id := range items {
			seen[id] = true
			if !slices.Contains(catalog, id) {
				t.Errorf("%s: %q is not in the catalog", c.ID, id)
			}
		}
		if slices.Contains(items, "automatikgetriebe") != (c.Transmission == "automatic") {
			t.Errorf("%s: transmission does not match", c.ID)
		}
		if c.Fuel == "electric" && slices.Contains(items, "e10-geeignet") {
			t.Errorf("%s: electric car on E10", c.ID)
		}
	}
	for _, id := range catalog {
		if !seen[id] {
			t.Errorf("no demo car has %q", id)
		}
	}
}

func TestDemoSellerUsesReservedNumbers(t *testing.T) {
	reserved := regexp.MustCompile(
		`^\+49(3023125|4066969|8999998|2214710|6990009)\d{3}$|^\+4917139200\d{2}$`)
	for _, c := range demoCars() {
		if _, phone := demoSeller(c); !reserved.MatchString(phone) {
			t.Errorf("%s: %s", c.ID, phone)
		}
	}
}
