```markdown
# Groupe 2 — Base de Connaissances : Maladies Fébriles

Module du système expert médical dédié aux maladies fébriles.

---

## 1. Livrable et Arborescence

- **Dépôt du groupe** : `maladies_febriles_g2`
- **Fichier officiel** : `connaissances/maladies_febriles.pl`

```text
Projet_Diagnostic/
└── connaissances/
    └── maladies_febriles.pl
```

---

## 2. Spécifications Techniques Prolog

Chaque règle dans le fichier `connaissances/maladies_febriles.pl` doit respecter strictement la structure suivante :

```prolog
regle(IdRegle, Hypothese, Antecedents, Score, Source).
```

### Description des arguments :
- **`IdRegle`** : Identifiant unique commençant obligatoirement par `gr2_` (ex. `gr2_regle_001`).
- **`Hypothese`** : Atome représentant la maladie en minuscules (ex. `paludisme`).
- **`Antecedents`** : Liste des symptômes requis sous forme d'atomes (ex. `[fievre, frisson, maux_de_tete]`).
- **`Score`** : Facteur de certitude compris entre `0.0` et `1.0`.
- **`Source`** : Référence médicale explicite entre simples quotes (ex. `'OMS - Guide Paludisme 2023'`).

### Convention de nommage :
Tous les faits et symptômes doivent être rédigés en **minuscules, sans accents, sans espaces, avec des tirants de bas (`_`)** (ex. `maux_de_tete`, `douleur_abdominale`).

---

## 3. Exigences du Module

- **Pathologies** : Au moins 5 maladies fébriles documentées.
- **Règles métier** : Au moins 20 règles au format SI...ALORS.
- **Examens complémentaires** : Identification des examens confirmant ou écartant chaque maladie, accompagnés de leurs sources.
```