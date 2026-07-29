#!/usr/bin/env bash

set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"

echo "Capturing initial checkpoints..."

mysql -u root ecommerce <<'SQL'
SELECT
    updated_at,
    customer_id
FROM customers
ORDER BY updated_at DESC, customer_id DESC
LIMIT 1;

SELECT
    updated_at,
    order_id
FROM orders
ORDER BY updated_at DESC, order_id DESC
LIMIT 1;
SQL

echo "Applying incremental changes..."

mysql -u root < "$PROJECT_ROOT/database/mysql/seed/003_simulate_incremental_changes.sql"

echo "Validating incremental changes..."

mysql -u root < "$PROJECT_ROOT/database/mysql/tests/001_validate_incremental_changes.sql"

echo "Incremental-change test completed."