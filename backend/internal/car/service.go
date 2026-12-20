package car

import (
	"context"
)

// Store is what the service needs from the database. *Repository
// implements it; tests use a fake.
type Store interface {
	Search(ctx context.Context, f Filter, page, pageSize int) ([]Car, bool, error)
	Count(ctx context.Context, f Filter) (int, error)
	Get(ctx context.Context, id string) (Car, error)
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

// Get returns one car or ErrNotFound.
func (s *Service) Get(ctx context.Context, id string) (Car, error) {
	return s.store.Get(ctx, id)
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
