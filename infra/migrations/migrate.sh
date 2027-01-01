#!/bin/sh

set -eu

: "${DATABASE_URL:?DATABASE_URL is required}"

run_migration() {
    SERVICE="$1"
    MIGRATION_TABLE="$2"

    echo "Running migrations for ${SERVICE}..."

    migrate \
        -path "/migrations/${SERVICE}" \
        -database "${DATABASE_URL}&x-migrations-table=${MIGRATION_TABLE}" \
        up

    echo "Migrations completed for ${SERVICE}."
}

run_migration user user_service_schema_migrations
run_migration content content_service_schema_migrations
run_migration interaction interaction_service_schema_migrations
run_migration upload upload_service_schema_migrations

echo "All database migrations completed successfully."