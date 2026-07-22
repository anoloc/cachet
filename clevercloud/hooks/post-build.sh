#!/bin/bash -l

set -e # Exit immediately if a command exits with a non-zero status.

cd ${APP_HOME}

php artisan vendor:publish --tag=laravel-assets --force
php artisan vendor:publish --tag=cachet-assets --force
php artisan filament:assets

php artisan livewire:publish --assets
