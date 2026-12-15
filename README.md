# Boutique FlightPHP (TD e-commerce)

## Installation
```bash
composer install
sqlite3 data/shop.db < sql/schema.sql
php -S localhost:8000 -t public
```
Puis ouvrir http://localhost:8000/

## Organisation
- `public/index.php` : point d'entrée
- `app/routes/front.php` : site public ; `app/routes/admin.php` : backoffice
- `app/views/` : vues ; `app/models/` : accès à la base
- `sql/schema.sql` : création des tables et données
