#!/usr/bin/env bash
# INCOMPLETE LEARNING EXAMPLE: no setup is performed by this file.
# WARNING: Do NOT use the students / courses example domain. Use your own Project 1 domain.
# Write this script yourself. Adapt and cite the course examples:
#   Module 2: 1_Laravel/5. Bearer Token APIs/run1-5.sh
#   Module 3: 1_Docker/4. Containerizing Laravel with Docker/run1-5-docker.sh
# Those scripts copy the lesson's student API; yours must build YOUR API from api-src/.
set -e

# TODO: Find the folder of this script so it works from any directory.
# TODO: Check that docker and "docker compose" exist; stop with a clear message if not.
# TODO: Copy env.example to .env (generated, never submitted) before the first docker compose command.
# TODO: Build the images and create the Laravel ^13.0 project in laravel/ (composer, inside the php container).
# TODO: Write laravel/.env (DB_* matching the MYSQL_* values); install dependencies; generate the app key.
# TODO: Install Sanctum; copy YOUR files from api-src/ into laravel/ (controllers, models,
#       routes, migrations, seeders, public/test_client.html).
# TODO: Start nginx, php, and mysql; wait until mysql is healthy (healthcheck) and the
#       nginx and php containers are running.
# TODO: Run migrations and seeders (skip tables that already exist so the script can run again).
# TODO: Print the API URL, the test commands, and how to stop (docker compose down).
# Remove the placeholder exit once your script has been implemented and tested in a fresh copy.
echo "TODO: implement setup.sh. Nothing was built or started." >&2
exit 1
