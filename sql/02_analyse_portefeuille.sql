-- Analyse du portefeuille de prêts et du risque de crédit

-- 1. KPI du portefeuille
SELECT
    COUNT(*)                                                      AS nb_prets,
    ROUND(SUM(montant) / 1000000.0, 1)                            AS encours_millions,
    ROUND(AVG(montant), 0)                                        AS montant_moyen,
    ROUND(AVG(taux_interet), 2)                                   AS taux_interet_moyen,
    ROUND(100.0 * AVG(defaut), 1)                                 AS taux_defaut_pct,
    ROUND(SUM(CASE WHEN defaut = 1 THEN montant ELSE 0 END) / 1000000.0, 1) AS montant_en_defaut_millions
FROM prets;

-- 2. Taux de défaut selon la part du revenu consacrée au prêt
SELECT tranche_part_revenu,
       COUNT(*)                      AS nb_prets,
       ROUND(100.0 * AVG(defaut), 1) AS taux_defaut_pct
FROM prets
GROUP BY tranche_part_revenu
ORDER BY MIN(part_revenu);

-- 3. Taux de défaut par objet du prêt, avec classement (fonction de fenêtrage)
SELECT objet_pret,
       COUNT(*)                                        AS nb_prets,
       ROUND(100.0 * AVG(defaut), 1)                   AS taux_defaut_pct,
       RANK() OVER (ORDER BY AVG(defaut) DESC)         AS rang_risque
FROM prets
GROUP BY objet_pret
ORDER BY rang_risque;

-- 4. Taux de défaut et taux d'intérêt moyen par note de prêt
SELECT note_pret,
       COUNT(*)                      AS nb_prets,
       ROUND(AVG(taux_interet), 2)   AS taux_interet_moyen,
       ROUND(100.0 * AVG(defaut), 1) AS taux_defaut_pct
FROM prets
GROUP BY note_pret
ORDER BY note_pret;

-- 5. Classes de risque du score : défaut réel, encours et part des défauts
SELECT classe_risque,
       COUNT(*)                                                 AS nb_prets,
       ROUND(100.0 * AVG(proba_defaut), 1)                      AS proba_moyenne_pct,
       ROUND(100.0 * AVG(defaut), 1)                            AS taux_defaut_reel_pct,
       ROUND(SUM(montant) / 1000000.0, 1)                       AS encours_millions,
       ROUND(100.0 * SUM(defaut) / SUM(SUM(defaut)) OVER (), 1) AS part_des_defauts_pct
FROM prets
GROUP BY classe_risque
ORDER BY classe_risque;

-- 6. Profils les plus risqués : locataires, plus de 30 % du revenu, défaut passé
SELECT logement, defaut_passe,
       COUNT(*)                      AS nb_prets,
       ROUND(100.0 * AVG(defaut), 1) AS taux_defaut_pct
FROM prets
WHERE part_revenu > 0.30
GROUP BY logement, defaut_passe
HAVING COUNT(*) >= 50
ORDER BY taux_defaut_pct DESC;
