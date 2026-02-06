SELECT plan(4);

SELECT has_function(
    'public',
    'fn_articles_vendus_par_annee_fast',
    ARRAY['integer'],
    'La fonction existe'
);

SELECT is(
    (SELECT COUNT(*) FROM fn_articles_vendus_par_annee_fast(2025)),
    2,
    'Deux lignes retournées pour 2025'
);

SELECT is(
    (SELECT montant_total
     FROM fn_articles_vendus_par_annee_fast(2025)
     WHERE nom_article = 'Ordinateur HP'),
    1700,
    'Montant total correct'
);

SELECT is(
    (SELECT COUNT(*) FROM fn_articles_vendus_par_annee_fast(2030)),
    0,
    'Aucune vente en 2030'
);

SELECT * FROM finish();

