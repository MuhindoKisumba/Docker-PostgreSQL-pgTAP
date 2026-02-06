CREATE OR REPLACE FUNCTION fn_articles_vendus_par_annee_fast(p_annee INT)
RETURNS TABLE (
    id_article INT,
    nom_article TEXT,
    date_vente DATE,
    quantite INT,
    prix_unitaire NUMERIC,
    montant_total NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY
    SELECT
        a.id_article,
        a.nom_article,
        v.date_vente,
        lv.quantite,
        lv.prix_unitaire,
        lv.quantite * lv.prix_unitaire
    FROM ventes v
    JOIN ligne_vente lv ON v.id_vente = lv.id_vente
    JOIN articles a ON a.id_article = lv.id_article
    WHERE EXTRACT(YEAR FROM v.date_vente) = p_annee;
END $$;

