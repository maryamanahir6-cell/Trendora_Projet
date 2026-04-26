#!/bin/bash
echo "=== Setup du projet ==="

cp backend/.env.example backend/.env
sed -i 's/DB_HOST=.*/DB_HOST=db/' backend/.env
sed -i 's/SESSION_DRIVER=.*/SESSION_DRIVER=file/' backend/.env
sed -i 's/CACHE_STORE=.*/CACHE_STORE=file/' backend/.env
sed -i 's/QUEUE_CONNECTION=.*/QUEUE_CONNECTION=sync/' backend/.env

cd backend && composer install --ignore-platform-reqs && cd ..

docker compose up -d

echo "Attente démarrage des containers..."
sleep 10

docker compose exec app php artisan key:generate
docker compose exec app php artisan migrate --force
docker compose exec app chown -R www-data:www-data /var/www/storage /var/www/bootstrap/cache

echo ""
echo "=== Projet prêt ! ==="
echo "Laravel    → http://localhost:8081"
echo "Angular    → http://localhost:4200"
echo "PhpMyAdmin → http://localhost:8080"
