// Package car serves used car listings: repository (SQL), service
// (validation) and HTTP handlers.
package car

import (
	"errors"
	"fmt"
	"time"
)

var (
	// ErrNotFound is returned when a car id does not exist.
	ErrNotFound = errors.New("car not found")
	// ErrSold is returned for an inquiry about a sold car.
	ErrSold = errors.New("car is sold")
	// ErrInvalidMessage is returned for an empty or too long inquiry.
	ErrInvalidMessage = fmt.Errorf("message must have 1 to %d characters", MaxMessageLength)
)

// MaxMessageLength of an inquiry, in characters.
const MaxMessageLength = 2000

// Car is one listing exactly as the app expects it (snake_case JSON).
type Car struct {
	ID                    string    `json:"id"`
	Make                  string    `json:"make"`
	Model                 string    `json:"model"`
	Variant               string    `json:"variant"`
	PriceEUR              int       `json:"price_eur"`
	PreviousPriceEUR      *int      `json:"previous_price_eur"`
	FirstRegistrationYear int       `json:"first_registration_year"`
	MileageKM             int       `json:"mileage_km"`
	Fuel                  string    `json:"fuel"`
	Transmission          string    `json:"transmission"`
	PowerPS               int       `json:"power_ps"`
	Color                 string    `json:"color"`
	City                  string    `json:"city"`
	ImageURLs             []string  `json:"image_urls"`
	Description           string    `json:"description"`
	IsSold                bool      `json:"is_sold"`
	ListedAt              time.Time `json:"listed_at"`
	ConsumptionL100KM     *float64  `json:"consumption_l100km"`
	DistanceKM            *int      `json:"distance_km"`
	SellerType            string    `json:"seller_type"` // private | dealer
	SellerPhone           string    `json:"seller_phone"`
}

// Details is a car with everything only the details page needs. Search
// results leave the equipment out: up to 111 entries per car.
type Details struct {
	Car
	Equipment []Equipment `json:"equipment"`
}

// Equipment is one entry of «Ausstattung & Details».
type Equipment struct {
	ID       string `json:"id"`
	Category string `json:"category"`
	Group    string `json:"group"` // sub-heading, may be empty
	Name     string `json:"name"`
}

// PricePoint is the price of a car on one day.
type PricePoint struct {
	Date     Date `json:"date"`
	PriceEUR int  `json:"price_eur"`
}

// Date is a calendar day, encoded as "2026-12-20".
type Date struct{ time.Time }

// MarshalJSON encodes the day without time and zone.
func (d Date) MarshalJSON() ([]byte, error) {
	return []byte(`"` + d.Format(time.DateOnly) + `"`), nil
}

// Page is one page of search results.
type Page struct {
	Items   []Car `json:"items"`
	Total   int   `json:"total"`
	Page    int   `json:"page"`
	HasMore bool  `json:"has_more"`
}

// Allowed enum values.
var (
	Fuels         = []string{"petrol", "diesel", "electric", "hybrid"}
	Transmissions = []string{"manual", "automatic"}
	Sorts         = []string{"newest", "price_asc", "price_desc", "mileage_asc"}
)

// Filter narrows a search. Nil pointers and empty slices mean "no limit".
type Filter struct {
	Q            string
	Makes        []string
	Models       []string
	PriceMin     *int
	PriceMax     *int
	YearMin      *int
	YearMax      *int
	MileageMax   *int
	Fuels        []string
	Transmission string
	Sort         string
}

// Paging defaults and limits.
const (
	DefaultPageSize = 20
	MaxPageSize     = 100
)
