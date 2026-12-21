package car

import (
	"context"
	"strings"
	"unicode/utf8"
)

// Store is what the service needs from the database. *Repository
// implements it; tests use a fake.
type Store interface {
	Search(ctx context.Context, f Filter, page, pageSize int) ([]Car, bool, error)
	Count(ctx context.Context, f Filter) (int, error)
	Get(ctx context.Context, id string) (Car, error)
	Equipment(ctx context.Context, carID string) ([]Equipment, error)
	CreateInquiry(ctx context.Context, carID, message string) error
	Exists(ctx context.Context, id string) (bool, error)
	PriceHistory(ctx context.Context, id string) ([]PricePoint, error)
	Makes(ctx context.Context) ([]string, error)
	Models(ctx context.Context, makes []string) ([]string, error)
	Ping(ctx context.Context) error
}

// Service holds the use cases behind the HTTP handlers.
type Service struct {
	store Store
}

// NewService creates a service on top of a store.
func NewService(store Store) *Service {
	return &Service{store: store}
}

// Search returns one page of matching cars. page starts at 1.
func (s *Service) Search(ctx context.Context, f Filter, page, pageSize int) (Page, error) {
	items, hasMore, err := s.store.Search(ctx, f, page, pageSize)
	if err != nil {
		return Page{}, err
	}
	total, err := s.store.Count(ctx, f)
	if err != nil {
		return Page{}, err
	}
	if items == nil {
		items = []Car{}
	}
	return Page{Items: items, Total: total, Page: page, HasMore: hasMore}, nil
}

// Count returns the number of matches.
func (s *Service) Count(ctx context.Context, f Filter) (int, error) {
	return s.store.Count(ctx, f)
}

// Get returns one car with its equipment, or ErrNotFound.
func (s *Service) Get(ctx context.Context, id string) (Details, error) {
	c, err := s.store.Get(ctx, id)
	if err != nil {
		return Details{}, err
	}
	items, err := s.store.Equipment(ctx, id)
	if err != nil {
		return Details{}, err
	}
	if items == nil {
		items = []Equipment{}
	}
	return Details{Car: c, Equipment: items}, nil
}

// CreateInquiry stores a message to the seller of an available car.
func (s *Service) CreateInquiry(ctx context.Context, carID, message string) error {
	message = strings.TrimSpace(message)
	if n := utf8.RuneCountInString(message); n == 0 || n > MaxMessageLength {
		return ErrInvalidMessage
	}
	c, err := s.store.Get(ctx, carID)
	if err != nil {
		return err
	}
	if c.IsSold {
		return ErrSold
	}
	return s.store.CreateInquiry(ctx, carID, message)
}

// PriceHistory returns the history of an existing car, or ErrNotFound.
func (s *Service) PriceHistory(ctx context.Context, id string) ([]PricePoint, error) {
	ok, err := s.store.Exists(ctx, id)
	if err != nil {
		return nil, err
	}
	if !ok {
		return nil, ErrNotFound
	}
	points, err := s.store.PriceHistory(ctx, id)
	if points == nil {
		points = []PricePoint{}
	}
	return points, err
}

// Makes returns all makes.
func (s *Service) Makes(ctx context.Context) ([]string, error) {
	return nonNil(s.store.Makes(ctx))
}

// Models returns the models of the given makes.
func (s *Service) Models(ctx context.Context, makes []string) ([]string, error) {
	return nonNil(s.store.Models(ctx, makes))
}

// Healthy checks the database.
func (s *Service) Healthy(ctx context.Context) error {
	return s.store.Ping(ctx)
}

// nonNil makes JSON encode [] instead of null.
func nonNil(v []string, err error) ([]string, error) {
	if v == nil {
		v = []string{}
	}
	return v, err
}
