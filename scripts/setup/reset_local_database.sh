#!/usr/bin/env bash

set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"

echo "Recreating ecommerce database..."

mysql -u root < "$PROJECT_ROOT/database/mysql/ddl/001_create_database.sql"
mysql -u root < "$PROJECT_ROOT/database/mysql/ddl/002_create_tables.sql"
mysql -u root < "$PROJECT_ROOT/database/mysql/seed/001_seed_reference_data.sql"
mysql -u root < "$PROJECT_ROOT/database/mysql/seed/002_seed_customers_orders.sql"

echo "Database recreated and initial data loaded successfully."