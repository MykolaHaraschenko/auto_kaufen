package car

import (
	"fmt"
	"strings"
)

// carColumns selects every Car field. previous_price_eur is the price
// 7 days ago, or NULL when it is the same as today's.
const carColumns = `
	c.id, c.make, c.model, c.variant, c.price_eur,
	NULLIF(prev.price_eur, c.price_eur) AS previous_price_eur,
	c.first_registration_year, c.mileage_km, c.fuel, c.transmission,
	c.power_ps, c.color, c.city, c.image_urls, c.description, c.is_sold,
	c.listed_at, c.consumption_l100km, c.distance_km, c.seller_type,
	c.seller_phone`

// prevPriceJoin finds the last known price at least 7 days old.
const prevPriceJoin = `
	LEFT JOIN LATERAL (
		SELECT ph.price_eur FROM price_history ph
		WHERE ph.car_id = c.id AND ph.date <= CURRENT_DATE - 7
		ORDER BY ph.date DESC LIMIT 1
	) prev ON TRUE`

// orderBy maps the API sort value to SQL. Only these strings ever reach
// the query; unknown values fall back to "newest". id makes it stable.
var orderBy = map[string]string{
	"newest":      "c.listed_at DESC, c.id",
	"price_asc":   "c.price_eur ASC, c.id",
	"price_desc":  "c.price_eur DESC, c.id",
	"mileage_asc": "c.mileage_km ASC, c.id",
}

// args collects positional parameters and returns their placeholders.
type args []any

func (a *args) add(v any) string {
	*a = append(*a, v)
	return fmt.Sprintf("$%d", len(*a))
}

// buildWhere turns a filter into a WHERE clause with $n placeholders.
// User input is never concatenated into SQL. Sold cars are hidden from
// search; they stay reachable by id (watchlist, compare).
func buildWhere(f Filter) (string, []any) {
	var a args
	conds := []string{"NOT c.is_sold"}

	// Every word must appear in make, model or variant.
	for _, word := range strings.Fields(f.Q) {
		p := a.add("%" + escapeLike(word) + "%")
		conds = append(conds,
			"(c.make || ' ' || c.model || ' ' || c.variant) ILIKE "+p)
	}
	if len(f.Makes) > 0 {
		conds = append(conds, "c.make = ANY("+a.add(f.Makes)+")")
	}
	if len(f.Models) > 0 {
		conds = append(conds, "c.model = ANY("+a.add(f.Models)+")")
	}
	if f.PriceMin != nil {
		conds = append(conds, "c.price_eur >= "+a.add(*f.PriceMin))
	}
	if f.PriceMax != nil {
		conds = append(conds, "c.price_eur <= "+a.add(*f.PriceMax))
	}
	if f.YearMin != nil {
		conds = append(conds, "c.first_registration_year >= "+a.add(*f.YearMin))
	}
	if f.YearMax != nil {
		conds = append(conds, "c.first_registration_year <= "+a.add(*f.YearMax))
	}
	if f.MileageMax != nil {
		conds = append(conds, "c.mileage_km <= "+a.add(*f.MileageMax))
	}
	if len(f.Fuels) > 0 {
		conds = append(conds, "c.fuel = ANY("+a.add(f.Fuels)+")")
	}
	if f.Transmission != "" {
		conds = append(conds, "c.transmission = "+a.add(f.Transmission))
	}
	return "WHERE " + strings.Join(conds, " AND "), a
}

// buildSearch returns the page query. It asks for one row more than the
// page size: if it comes back, there is a next page.
func buildSearch(f Filter, page, pageSize int) (string, []any) {
	where, params := buildWhere(f)
	a := args(params)
	order, ok := orderBy[f.Sort]
	if !ok {
		order = orderBy["newest"]
	}
	limit := a.add(pageSize + 1)
	offset := a.add((page - 1) * pageSize)
	sql := "SELECT " + carColumns + " FROM cars c" + prevPriceJoin + " " +
		where + " ORDER BY " + order + " LIMIT " + limit + " OFFSET " + offset
	return sql, a
}

// buildCount returns the number of matches for the filter.
func buildCount(f Filter) (string, []any) {
	where, params := buildWhere(f)
	return "SELECT count(*) FROM cars c " + where, params
}

// escapeLike makes %, _ and \ match literally in ILIKE.
func escapeLike(s string) string {
	return strings.NewReplacer(`\`, `\\`, `%`, `\%`, `_`, `\_`).Replace(s)
}
