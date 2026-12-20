// Package config reads the API configuration from environment variables.
package config

import (
	"fmt"
	"log/slog"
	"os"
	"strings"
	"time"
)

// Config holds all runtime settings of the API.
type Config struct {
	// Port the HTTP server listens on, e.g. "8080".
	Port string
	// DatabaseURL is a PostgreSQL connection string.
	DatabaseURL string
	// CORSOrigins lists allowed browser origins; "*" allows any.
	CORSOrigins []string
	// LogLevel is debug, info, warn or error.
	LogLevel slog.Level
	// Seed fills an empty database with demo cars on start.
	Seed bool
	// ShutdownTimeout bounds graceful shutdown.
	ShutdownTimeout time.Duration
}

// Load reads the configuration. DATABASE_URL is required.
func Load() (Config, error) {
	cfg := Config{
		Port:            env("PORT", "8080"),
		DatabaseURL:     os.Getenv("DATABASE_URL"),
		CORSOrigins:     splitList(env("CORS_ORIGINS", "*")),
		Seed:            env("SEED", "true") == "true",
		ShutdownTimeout: 10 * time.Second,
	}
	if cfg.DatabaseURL == "" {
		return Config{}, fmt.Errorf("DATABASE_URL is required")
	}
	if err := cfg.LogLevel.UnmarshalText([]byte(env("LOG_LEVEL", "info"))); err != nil {
		return Config{}, fmt.Errorf("LOG_LEVEL: %w", err)
	}
	return cfg, nil
}

func env(key, fallback string) string {
	if v, ok := os.LookupEnv(key); ok && v != "" {
		return v
	}
	return fallback
}

func splitList(s string) []string {
	var out []string
	for _, part := range strings.Split(s, ",") {
		if p := strings.TrimSpace(part); p != "" {
			out = append(out, p)
		}
	}
	return out
}
