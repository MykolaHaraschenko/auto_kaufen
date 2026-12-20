package car

import (
	"reflect"
	"strings"
	"testing"
)

func ptr(v int) *int { return &v }

func TestBuildWhereEmptyFilterHidesSoldOnly(t *testing.T) {
	where, args := buildWhere(Filter{})
	if where != "WHERE NOT c.is_sold" {
		t.Fatalf("where = %q", where)
	}
	if len(args) != 0 {
		t.Fatalf("args = %v", args)
	}
}

func TestBuildWhereAllFieldsAreParameterized(t *testing.T) {
	f := Filter{
		Q:            "golf tsi",
		Makes:        []string{"VW", "BMW"},
		Models:       []string{"Golf"},
		PriceMin:     ptr(5000),
		PriceMax:     ptr(20000),
		YearMin:      ptr(2018),
		YearMax:      ptr(2022),
		MileageMax:   ptr(100000),
		Fuels:        []string{"petrol", "hybrid"},
		Transmission: "automatic",
	}
	where, args := buildWhere(f)

	want := []any{
		"%golf%", "%tsi%",
		[]string{"VW", "BMW"}, []string{"Golf"},
		5000, 20000, 2018, 2022, 100000,
		[]string{"petrol", "hybrid"}, "automatic",
	}
	if !reflect.DeepEqual(args, want) {
		t.Fatalf("args =\n %#v\nwant\n %#v", args, want)
	}
	for _, part := range []string{
		"ILIKE $1", "ILIKE $2", "c.make = ANY($3)", "c.model = ANY($4)",
		"c.price_eur >= $5", "c.price_eur <= $6",
		"c.first_registration_year >= $7", "c.first_registration_year <= $8",
		"c.mileage_km <= $9", "c.fuel = ANY($10)", "c.transmission = $11",
	} {
		if !strings.Contains(where, part) {
			t.Errorf("where %q misses %q", where, part)
		}
	}
	// User text must never appear in the SQL itself.
	if strings.Contains(where, "golf") || strings.Contains(where, "VW") {
		t.Errorf("user input leaked into SQL: %q", where)
	}
}

func TestEscapeLike(t *testing.T) {
	_, args := buildWhere(Filter{Q: `100%_\`})
	if got := args[0]; got != `%100\%\_\\%` {
		t.Fatalf("pattern = %q", got)
	}
}

func TestBuildSearchSortAndPaging(t *testing.T) {
	tests := []struct {
		sort, order string
	}{
		{"newest", "ORDER BY c.listed_at DESC, c.id"},
		{"price_asc", "ORDER BY c.price_eur ASC, c.id"},
		{"price_desc", "ORDER BY c.price_eur DESC, c.id"},
		{"mileage_asc", "ORDER BY c.mileage_km ASC, c.id"},
		{"'; DROP TABLE cars; --", "ORDER BY c.listed_at DESC, c.id"},
	}
	for _, tt := range tests {
		sql, args := buildSearch(Filter{Sort: tt.sort, PriceMax: ptr(1)}, 3, 20)
		if !strings.Contains(sql, tt.order) {
			t.Errorf("sort %q: sql %q", tt.sort, sql)
		}
		if strings.Contains(sql, "DROP") {
			t.Errorf("sort value reached SQL")
		}
		// price_max, then LIMIT page size + 1, OFFSET (page-1)*size.
		if !reflect.DeepEqual(args, []any{1, 21, 40}) {
			t.Errorf("args = %v", args)
		}
		if !strings.Contains(sql, "LIMIT $2 OFFSET $3") {
			t.Errorf("paging placeholders wrong: %q", sql)
		}
	}
}

func TestBuildCountUsesSameWhere(t *testing.T) {
	f := Filter{Makes: []string{"Audi"}}
	sql, args := buildCount(f)
	where, wantArgs := buildWhere(f)
	if !strings.HasSuffix(sql, where) || !reflect.DeepEqual(args, wantArgs) {
		t.Fatalf("count %q %v", sql, args)
	}
}
