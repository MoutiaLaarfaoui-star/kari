-- 1) véhicules disponibles aujourd'hui

SELECT v.*
FROM vehicule v
WHERE NOT EXISTS (
    SELECT 1
    FROM reservation r
    WHERE r.id_vehicule = v.id_vehicule
      AND r.statut IN ('confirmee', 'en_cours')
      AND CURDATE() BETWEEN r.date_debut AND r.date_fin
);

-- 2) réservations d'un client avec modèle et immatriculation

SELECT
    c.nom,
    c.prenom,
    v.marque,
    v.modele,
    v.immatriculation,
    r.date_debut,
    r.date_fin
FROM reservation r

INNER JOIN client c
    ON r.id_client = c.id_client

INNER JOIN vehicule v
    ON r.id_vehicule = v.id_vehicule

WHERE c.id_client = 1;

-- 3) 