# Suivi du risque de crédit et score de défaut

Analyse d'un portefeuille de **32 409 prêts à la consommation** pour identifier les profils qui font défaut, suivre les **KPI du portefeuille** et construire un **score de défaut** simple et explicable (régression logistique).

**Outils :** Python (pandas, scikit-learn, matplotlib), SQL, Power BI

## Résultats clés

| KPI | Valeur |
| --- | --- |
| Prêts analysés | 32 409 (après nettoyage) |
| Encours | 310,9 millions |
| Taux de défaut | **21,9 %** |
| Montant en défaut | 76,9 millions |
| Qualité du score (AUC test) | **0,87** |

- **Endettement :** au-delà de 30 % du revenu consacré au prêt, **70 %** des prêts font défaut (contre 12 % sous 10 %).
- **Revenu :** le taux de défaut passe de 46 % sous 30 000 à 10 % au-dessus de 100 000 de revenu annuel.
- **Objet du prêt :** les rachats de crédits (29 %) et les prêts santé (27 %) sont les plus risqués.
- **Logement :** les locataires font défaut 4 fois plus que les propriétaires (32 % contre 7,5 %).
- **Score :** la classe E (20 % des prêts) concentre **65 % des défauts**, avec 71 % de défaut réel, alors que la classe A n'a que 2 % de défaut.

![Défaut selon la part du revenu](images/defaut_part_revenu.png)
![Défaut par objet du prêt](images/defaut_objet.png)
![Défaut par classe de risque](images/defaut_classe_risque.png)
![Courbe ROC](images/courbe_roc.png)

## Méthode

1. **Nettoyage :** 165 doublons supprimés, 7 valeurs impossibles retirées (âge au-delà de 100 ans, ancienneté dans l'emploi au-delà de 60 ans), ancienneté manquante remplacée par la médiane, taux d'intérêt manquant remplacé par la médiane de la note du prêt.
2. **Analyse :** taux de défaut par revenu, part du revenu, objet, note, logement et défaut passé.
3. **Score :** régression logistique entraînée sur 80 % des prêts, testée sur 20 % (AUC 0,87).
4. **Classes de risque :** portefeuille découpé en 5 classes de même taille, de A (faible) à E (élevé).

## Recommandations

1. Fixer un **seuil d'endettement** : au-delà de 30 % du revenu, refus ou garantie supplémentaire.
2. **Rachats de crédits et prêts santé :** justificatifs supplémentaires.
3. **Utiliser les classes de risque :** acceptation rapide en A et B, étude approfondie ou tarification plus élevée en E.

## Contenu du projet

| Dossier / fichier | Rôle |
| --- | --- |
| `notebooks/01_risque_credit.ipynb` | Nettoyage, KPI, analyse, score, classes de risque, export |
| `sql/01_creation_table.sql` | Création de la table `prets` (PostgreSQL / SQLite) |
| `sql/02_analyse_portefeuille.sql` | 6 requêtes : KPI, défaut par profil, fonctions de fenêtrage, classes de risque |
| `data/raw/` | Données d'origine |
| `data/processed/` | Tables nettoyées et scorées pour SQL et Power BI |
| `powerbi/guide_dashboard.md` | Mesures DAX et construction du dashboard |
| `images/` | Graphiques |

## Lancer le projet

```bash
pip install -r requirements.txt
cd notebooks
jupyter notebook 01_risque_credit.ipynb
```

## Données

Jeu de données public **Credit Risk Dataset** (Kaggle, « credit_risk_dataset.csv », aussi publié sur OpenML sous licence CC0) : 32 581 prêts, 12 colonnes.

**Limites :** pas de date ni de pays, pas de suivi dans le temps, montants sans devise. Dans ces données, presque tous les locataires qui consacrent plus de 30 % de leur revenu au prêt font défaut, ce qui ressemble à une particularité du jeu de données plutôt qu'à une règle générale. Le score est un exercice d'analyse, pas un modèle validé pour la production.

---
Projet réalisé par **Ikram Guesmi**, élève ingénieure en informatique (ISTY, Université Paris-Saclay).
