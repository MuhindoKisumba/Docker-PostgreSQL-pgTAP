CREATE EXTENSION IF NOT EXISTS pgtap;

CREATE TABLE articles (
    id_article SERIAL PRIMARY KEY,
    nom_article TEXT NOT NULL
);

CREATE TABLE ventes (
    id_vente SERIAL PRIMARY KEY,
    date_vente DATE NOT NULL
);

CREATE TABLE ligne_vente (
    id_ligne SERIAL PRIMARY KEY,
    id_vente INT REFERENCES ventes(id_vente),
    id_article INT REFERENCES articles(id_article),
    quantite INT NOT NULL,
    prix_unitaire NUMERIC NOT NULL
);

INSERT INTO articles (nom_article) VALUES
('Ordinateur HP'),
('Souris Logitech');

INSERT INTO ventes (date_vente) VALUES
('2025-03-15'),
('2024-12-20');

INSERT INTO ligne_vente (id_vente, id_article, quantite, prix_unitaire) VALUES
(1, 1, 2, 850),
(1, 2, 5, 25),
(2, 1, 1, 800);

