#!/bin/bash
# One-command setup: bash setup.sh
# Ref: 4-2. run1-5-docker.sh.pdf pp. 5-22; 4-2. run1-4.sh.pdf pp. 17-22; 5-2. run1-5.sh.pdf pp. 5-6, 10;
#      module3/code/1_Docker/4. Containerizing Laravel with Docker/run1-5-docker.sh; module2/code/1_Laravel/5. Bearer Token APIs/run1-5.sh
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$SCRIPT_DIR/api-src"
TARGET_DIR="$SCRIPT_DIR/laravel"
cd "$SCRIPT_DIR"

# 1. Check Docker
if ! command -v docker >/dev/null 2>&1; then
    echo "Docker is not installed. Install Docker Desktop (Windows: use WSL2)." >&2
    exit 1
fi
if ! docker compose version >/dev/null 2>&1; then
    echo "\"docker compose\" is not available. Update Docker Desktop." >&2
    exit 1
fi
if ! docker info >/dev/null 2>&1; then
    echo "Docker is not running. Start Docker Desktop and try again." >&2
    exit 1
fi

# 2. MYSQL_* values for Docker Compose
cp env.example .env
set -a
source .env
set +a

# Run a command in a temporary php container
php_run() { docker compose run --rm --no-deps -T -e COMPOSER_ALLOW_SUPERUSER=1 php "$@"; }

# 3. Build images, create Laravel project
docker compose config --quiet
docker compose build

if [[ ! -f "$TARGET_DIR/artisan" ]]; then
    docker compose run --rm --no-deps -T -e COMPOSER_ALLOW_SUPERUSER=1 -v "$SCRIPT_DIR:/work" -w /work php \
        composer create-project laravel/laravel laravel "^13.0" --no-scripts
fi

# 4. Laravel .env (DB_* match MYSQL_*)
docker compose run --rm --no-deps -T \
    -e DB_DATABASE="$MYSQL_DATABASE" -e DB_USERNAME="$MYSQL_USER" -e DB_PASSWORD="$MYSQL_PASSWORD" \
    php sh -c '
    [ -f .env ] || cp .env.example .env
    sed -E \
        -e "s|^APP_DEBUG=.*|APP_DEBUG=false|" \
        -e "s|^DB_CONNECTION=.*|DB_CONNECTION=mysql|" \
        -e "s|^#? *DB_HOST=.*|DB_HOST=mysql|" \
        -e "s|^#? *DB_PORT=.*|DB_PORT=3306|" \
        -e "s|^#? *DB_DATABASE=.*|DB_DATABASE=$DB_DATABASE|" \
        -e "s|^#? *DB_USERNAME=.*|DB_USERNAME=$DB_USERNAME|" \
        -e "s|^#? *DB_PASSWORD=.*|DB_PASSWORD=$DB_PASSWORD|" \
        -e "s|^SESSION_DRIVER=.*|SESSION_DRIVER=file|" \
        -e "s|^CACHE_STORE=.*|CACHE_STORE=file|" \
        -e "s|^QUEUE_CONNECTION=.*|QUEUE_CONNECTION=sync|" \
        .env > .env.tmp
    mv .env.tmp .env'

php_run composer install --no-interaction --no-scripts
php_run php artisan package:discover
if ! grep -q '^APP_KEY=base64:' "$TARGET_DIR/.env"; then
    php_run php artisan key:generate --force
fi

# Install Sanctum
if [[ ! -f "$TARGET_DIR/config/sanctum.php" ]]; then
    php_run php artisan install:api --no-interaction --without-migration-prompt
fi

# 5. Copy my files from api-src/
docker compose run --rm --no-deps -T -v "$SOURCE_DIR:/source:ro" php sh -c '
    mkdir -p app/Http/Controllers/Api
    for f in \
        app/Http/Controllers/Api/AuthController.php \
        app/Http/Controllers/Api/ProjectController.php \
        app/Http/Controllers/Api/TaskController.php \
        app/Models/User.php \
        app/Models/Project.php \
        app/Models/Task.php \
        routes/api.php \
        database/migrations/2026_12_11_000001_create_projects_table.php \
        database/migrations/2026_12_11_000002_create_tasks_table.php \
        database/seeders/ProjectSeeder.php \
        database/seeders/UserSeeder.php \
        public/test_client.html
    do
        cp "/source/$f" "$f"
    done'

# Let PHP-FPM write to storage
php_run chown -R www-data:www-data storage bootstrap/cache

# 6. Start the containers and wait until healthy
docker compose up -d --wait

# 7. Migrations and seeders (skip tables that already exist)
table_exists() {
    docker compose exec -T -e T="$1" mysql sh -c \
        'mysql -u "$MYSQL_USER" -p"$MYSQL_PASSWORD" -N -e "SHOW TABLES LIKE \"$T\"" "$MYSQL_DATABASE" 2>/dev/null' | grep -q .
}

TOKENS_MIGRATION=$(ls "$TARGET_DIR"/database/migrations/*_create_personal_access_tokens_table.php | head -1)
TOKENS_MIGRATION="database/migrations/$(basename "$TOKENS_MIGRATION")"
table_exists users || docker compose exec -T php php artisan migrate --path=database/migrations/0001_01_01_000000_create_users_table.php --force
table_exists personal_access_tokens || docker compose exec -T php php artisan migrate --path="$TOKENS_MIGRATION" --force
docker compose exec -T php php artisan migrate --path=database/migrations/2026_12_11_000001_create_projects_table.php --force
docker compose exec -T php php artisan migrate --path=database/migrations/2026_12_11_000002_create_tasks_table.php --force
docker compose exec -T php php artisan db:seed --class=ProjectSeeder --force
docker compose exec -T php php artisan db:seed --class=UserSeeder --force

# 8. Done
echo "Setup complete. API: http://localhost:8000/api/projects"
echo "Stop: docker compose down (add -v to delete the database)"
