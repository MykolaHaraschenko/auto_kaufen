package car

import (
	"context"
	"errors"
	"fmt"

	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgxpool"
)

// Repository reads cars from PostgreSQL.
type Repository struct {
	pool *pgxpool.Pool
}

// NewRepository wraps a connection pool.
func NewRepository(pool *pgxpool.Pool) *Repository {
	return &Repository{pool: pool}
}

// Search returns one page and whether more pages follow.
func (r *Repository) Search(ctx context.Context, f Filter, page, pageSize int) ([]Car, bool, error) {
	sql, params := buildSearch(f, page, pageSize)
	rows, err := r.pool.Query(ctx, sql, params...)
	if err != nil {
		return nil, false, fmt.Errorf("search cars: %w", err)
	}
	cars, err := pgx.CollectRows(rows, scanCar)
	if err != nil {
		return nil, false, fmt.Errorf("scan cars: %w", err)
	}
	hasMore := len(cars) > pageSize
	if hasMore {
		cars = cars[:pageSize]
	}
	return cars, hasMore, nil
}

// Count returns the number of cars matching the filter.
func (r *Repository) Count(ctx context.Context, f Filter) (int, error) {
	sql, params := buildCount(f)
	var n int
	if err := r.pool.QueryRow(ctx, sql, params...).Scan(&n); err != nil {
		return 0, fmt.Errorf("count cars: %w", err)
	}
	return n, nil
}

// Get returns one car, sold or not. ErrNotFound if it does not exist.
func (r *Repository) Get(ctx context.Context, id string) (Car, error) {
	sql := "SELECT " + carColumns + " FROM cars c" + prevPriceJoin +
		" WHERE c.id = $1"
	rows, err := r.pool.Query(ctx, sql, id)
	if err != nil {
		return Car{}, fmt.Errorf("get car: %w", err)
	}
	c, err := pgx.CollectExactlyOneRow(rows, scanCar)
	if errors.Is(err, pgx.ErrNoRows) {
		return Car{}, ErrNotFound
	}
	if err != nil {
		return Car{}, fmt.Errorf("get car: %w", err)
	}
	return c, nil
}

// ByIDs returns the cars that exist, keyed by id.
func (r *Repository) ByIDs(ctx context.Context, ids []string) (map[string]Car, error) {
	rows, err := r.pool.Query(ctx, "SELECT "+carColumns+" FROM cars c"+
		prevPriceJoin+" WHERE c.id = ANY($1)", ids)
	if err != nil {
		return nil, fmt.Errorf("cars by id: %w", err)
	}
	cars, err := pgx.CollectRows(rows, scanCar)
	if err != nil {
		return nil, fmt.Errorf("scan cars by id: %w", err)
	}
	byID := make(map[string]Car, len(cars))
	for _, c := range cars {
		byID[c.ID] = c
	}
	return byID, nil
}

// Equipment returns what the car is equipped with, in display order.
func (r *Repository) Equipment(ctx context.Context, carID string) ([]Equipment, error) {
	rows, err := r.pool.Query(ctx, `
		SELECT e.id, e.category, e.group_name, e.name
		FROM car_equipment ce JOIN equipment e ON e.id = ce.equipment_id
		WHERE ce.car_id = $1 ORDER BY e.position`, carID)
	if err != nil {
		return nil, fmt.Errorf("equipment: %w", err)
	}
	items, err := pgx.CollectRows(rows, pgx.RowToStructByPos[Equipment])
	if err != nil {
		return nil, fmt.Errorf("scan equipment: %w", err)
	}
	return items, nil
}

// CreateInquiry stores a message about a car.
func (r *Repository) CreateInquiry(ctx context.Context, carID, message string) error {
	_, err := r.pool.Exec(ctx,
		"INSERT INTO inquiries (car_id, message) VALUES ($1, $2)", carID, message)
	if err != nil {
		return fmt.Errorf("create inquiry: %w", err)
	}
	return nil
}

// Exists reports whether a car with the id exists.
func (r *Repository) Exists(ctx context.Context, id string) (bool, error) {
	var ok bool
	err := r.pool.QueryRow(ctx,
		"SELECT EXISTS(SELECT 1 FROM cars WHERE id = $1)", id).Scan(&ok)
	if err != nil {
		return false, fmt.Errorf("car exists: %w", err)
	}
	return ok, nil
}

// PriceHistory returns daily prices, oldest first.
func (r *Repository) PriceHistory(ctx context.Context, id string) ([]PricePoint, error) {
	rows, err := r.pool.Query(ctx,
		"SELECT date, price_eur FROM price_history WHERE car_id = $1 ORDER BY date", id)
	if err != nil {
		return nil, fmt.Errorf("price history: %w", err)
	}
	points, err := pgx.CollectRows(rows, func(row pgx.CollectableRow) (PricePoint, error) {
		var p PricePoint
		err := row.Scan(&p.Date.Time, &p.PriceEUR)
		return p, err
	})
	if err != nil {
		return nil, fmt.Errorf("scan price history: %w", err)
	}
	return points, nil
}

// Makes returns all makes, sorted.
func (r *Repository) Makes(ctx context.Context) ([]string, error) {
	return r.strings(ctx, "SELECT DISTINCT make FROM cars ORDER BY make")
}

// Models returns the models of the given makes (all when empty), sorted.
func (r *Repository) Models(ctx context.Context, makes []string) ([]string, error) {
	if len(makes) == 0 {
		return r.strings(ctx, "SELECT DISTINCT model FROM cars ORDER BY model")
	}
	return r.strings(ctx,
		"SELECT DISTINCT model FROM cars WHERE make = ANY($1) ORDER BY model", makes)
}

// Ping checks the database connection (for /healthz).
func (r *Repository) Ping(ctx context.Context) error {
	return r.pool.Ping(ctx)
}

func (r *Repository) strings(ctx context.Context, sql string, params ...any) ([]string, error) {
	rows, err := r.pool.Query(ctx, sql, params...)
	if err != nil {
		return nil, fmt.Errorf("query: %w", err)
	}
	return pgx.CollectRows(rows, pgx.RowTo[string])
}

func scanCar(row pgx.CollectableRow) (Car, error) {
	var c Car
	err := row.Scan(
		&c.ID, &c.Make, &c.Model, &c.Variant, &c.PriceEUR, &c.PreviousPriceEUR,
		&c.FirstRegistrationYear, &c.MileageKM, &c.Fuel, &c.Transmission,
		&c.PowerPS, &c.Color, &c.City, &c.ImageURLs, &c.Description, &c.IsSold,
		&c.ListedAt, &c.ConsumptionL100KM, &c.DistanceKM, &c.SellerType,
		&c.SellerPhone,
	)
	if c.ImageURLs == nil {
		c.ImageURLs = []string{}
	}
	return c, err
}
