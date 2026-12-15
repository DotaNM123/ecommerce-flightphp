-- sql/schema.sql : création de la base (source de vérité, partagée via Git)
-- Utilisation : sqlite3 data/shop.db < sql/schema.sql

PRAGMA foreign_keys = OFF;
DROP TABLE IF EXISTS photo_produit;
DROP TABLE IF EXISTS produit;
DROP TABLE IF EXISTS categorie;
PRAGMA foreign_keys = ON;

CREATE TABLE categorie (
    id  INTEGER PRIMARY KEY AUTOINCREMENT,
    nom TEXT NOT NULL
);

CREATE TABLE produit (
    id           INTEGER PRIMARY KEY AUTOINCREMENT,
    nom          TEXT NOT NULL,
    prix         REAL NOT NULL,
    description  TEXT,
    note         INTEGER CHECK (note BETWEEN 1 AND 5),
    photo        TEXT,
    categorie_id INTEGER NOT NULL REFERENCES categorie(id)
);

CREATE TABLE photo_produit (
    id         INTEGER PRIMARY KEY AUTOINCREMENT,
    produit_id INTEGER NOT NULL REFERENCES produit(id),
    fichier    TEXT NOT NULL
);

INSERT INTO categorie (nom) VALUES ('Men''s'), ('Women''s'), ('Kid''s');

INSERT INTO produit (nom, prix, description, note, photo, categorie_id) VALUES
 ('Classic Spring',  120.00, 'Veste légère pour la mi-saison.',      5, 'men-01.jpg',   1),
 ('Air Force 1 X',    90.00, 'Baskets confortables au quotidien.',   4, 'men-02.jpg',   1),
 ('Love Nana ''20',   60.00, 'T-shirt en coton épais.',              3, 'men-03.jpg',   1),
 ('New Green Jacket', 75.00, 'Veste verte, coupe droite.',           4, 'women-01.jpg', 2),
 ('Classic Dress',    45.00, 'Robe élégante pour toutes occasions.', 5, 'women-02.jpg', 2),
 ('Spring Collection',130.00,'Ensemble de printemps.',               4, 'women-03.jpg', 2),
 ('School Collection', 80.00,'Tenue pour la rentrée.',               4, 'kid-01.jpg',   3),
 ('Summer Cap',        35.00,'Casquette légère.',                    3, 'kid-02.jpg',   3),
 ('Sport Set',         55.00,'Ensemble sportif.',                    5, 'kid-03.jpg',   3);

-- Photos supplémentaires de démonstration (produit 1)
INSERT INTO photo_produit (produit_id, fichier) VALUES
 (1, 'single-product-01.jpg'), (1, 'single-product-02.jpg');
