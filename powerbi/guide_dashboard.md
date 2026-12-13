# Construire le dashboard Power BI (30 à 45 minutes)

Power BI Desktop est gratuit (Microsoft Store, Windows).

## 1. Charger les données

1. **Accueil > Obtenir les données > Texte/CSV** et choisis `data/processed/prets.csv`.
2. Clique sur **Charger**. Vérifie que `montant`, `taux_interet`, `part_revenu` et `proba_defaut` sont en nombre décimal.

## 2. Créer les mesures DAX

Clic droit sur la table `prets` > **Nouvelle mesure**, puis colle chaque ligne :

```DAX
Nb prets = COUNTROWS(prets)
Encours = SUM(prets[montant])
Montant moyen = AVERAGE(prets[montant])
Taux interet moyen = AVERAGE(prets[taux_interet]) / 100
Taux defaut = DIVIDE(SUM(prets[defaut]), [Nb prets])
Montant en defaut = CALCULATE(SUM(prets[montant]), prets[defaut] = 1)
Proba defaut moyenne = AVERAGE(prets[proba_defaut])
```

Mets `Taux defaut`, `Taux interet moyen` et `Proba defaut moyenne` au format **Pourcentage**.

## 3. Page « Portefeuille »

| Zone | Visuel | Champs |
| --- | --- | --- |
| Haut | 5 **cartes** | Nb prets, Encours, Montant moyen, Taux defaut, Montant en defaut |
| Milieu gauche | **Histogramme groupé** | Axe : `tranche_part_revenu`, Valeur : Taux defaut |
| Milieu droite | **Graphique à barres** | Axe : `objet_pret`, Valeur : Taux defaut (tri décroissant) |
| Bas gauche | **Histogramme groupé** | Axe : `tranche_revenu`, Valeur : Taux defaut |
| Bas droite | **Graphique combiné** | Axe : `note_pret`, Colonnes : Nb prets, Ligne : Taux defaut |
| Côté | 3 **segments** (filtres) | `logement`, `objet_pret`, `defaut_passe` |

## 4. Page « Score de risque »

- **Histogramme groupé** : Axe `classe_risque`, Valeurs `Taux defaut` et `Proba defaut moyenne` (le score prédit et le défaut réel côte à côte).
- **Carte** : `Encours` filtré sur `classe_risque` = E (« encours à surveiller »).
- **Tableau** : `classe_risque`, Nb prets, Encours, Taux defaut.

Astuce : pour trier `tranche_revenu` et `tranche_part_revenu` dans le bon ordre, sélectionne la colonne > **Trier par colonne** > `revenu_annuel` ou `part_revenu`.

## 5. Finaliser pour GitHub

1. **Fichier > Enregistrer sous** : `powerbi/dashboard_risque_credit.pbix`.
2. Fais une capture de chaque page dans `images/` : `dashboard_portefeuille.png` et `dashboard_score.png`.
