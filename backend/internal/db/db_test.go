package db

import (
	"database/sql"
	"testing"

	"github.com/pressly/goose/v3"
)

func TestMigrationsParseWithGoose(t *testing.T) {
	// sql.Open with pgx is lazy and does not dial a database, which lets us
	// verify embedded migration discovery and SQL annotation parsing offline.
	sqlDB, err := sql.Open("pgx", "")
	if err != nil {
		t.Fatalf("open lazy sql.DB: %v", err)
	}
	defer sqlDB.Close()

	provider, err := newMigrationProvider(sqlDB)
	if err != nil {
		t.Fatalf("newMigrationProvider: %v", err)
	}

	sources := provider.ListSources()
	if len(sources) == 0 {
		t.Fatal("expected at least one embedded migration")
	}
	if sources[0].Version != 1 || sources[0].Type != goose.TypeSQL {
		t.Errorf("first migration = %+v, want version 1 SQL", sources[0])
	}
}
