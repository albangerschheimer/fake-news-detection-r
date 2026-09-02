<div align="center">

# Fake News Detection Using R

**Classifying news articles as FAKE or REAL with TF-IDF and two R models.**

[![CI](https://github.com/albangerschheimer/fake-news-detection-r/actions/workflows/ci.yml/badge.svg)](https://github.com/albangerschheimer/fake-news-detection-r/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![R](https://img.shields.io/badge/R-4.0%2B-276DC3.svg)](https://www.r-project.org/)
[![Articles](https://img.shields.io/badge/dataset-44%2C898%20articles-lightgrey.svg)](#dataset)

**Language / Langue — [English](#english-version) · [Français](#version-française)**

![Class distribution](figures/class_distribution.png)

</div>

---

# English version

## Fake News Detection Using R

This project uses **Natural Language Processing** and **Machine Learning** to classify news articles as **FAKE** or **REAL**.

The project is built with **R** and uses a **TF-IDF** representation of text data with two classification models:

- Naive Bayes
- Logistic Regression

---

## Project objective

The goal of this project is to detect fake news based on the textual content of news articles.

The model does not verify facts directly. Instead, it learns textual patterns from a labelled dataset and predicts whether a news article looks more similar to fake or real articles from the training data.

---

## Dataset

The dataset used is the **Fake and Real News Dataset** from Kaggle.

The original dataset contains two CSV files:

```text
Fake.csv
True.csv
```

A label column was added manually:

```text
Fake.csv -> FAKE
True.csv -> REAL
```

Both files are committed in this repository, so the project runs straight after
a clone — no Kaggle download needed:

```text
data/
├── Fake.csv     23,481 articles
└── True.csv     21,417 articles
```

Together they hold **44,898 articles**. Note that `data/` weighs about 110 MB,
which makes the clone slow on a poor connection.

#### Data quality

The raw dataset is not perfectly clean: **630 rows in `Fake.csv` and 1 row in
`True.csv` carry a title but an empty body.** They become empty documents in the
term-document matrix. `tests/test_data.R` pins those counts, so a silent change
to the data gets noticed.

---

## Project structure

```text
fake-news-detection-r/
├── data/
│   ├── Fake.csv
│   └── True.csv
├── figures/
│   ├── class_distribution.png
│   └── model_comparison.png
├── tests/
│   └── test_data.R
├── fake-news-detector.R
├── README.md
└── .gitignore
```

---

## Methodology

The project follows these steps:

1. Load fake and real news datasets
2. Add labels to each dataset
3. Merge both datasets
4. Clean the text data
5. Create a sample of 5000 articles
6. Transform text using TF-IDF
7. Train a Naive Bayes model
8. Train a Logistic Regression model
9. Compare model performances

---

## Text preprocessing

The text preprocessing includes:

- Lowercasing
- Removing punctuation
- Removing numbers
- Removing English stopwords
- Removing extra whitespaces

---

## Class distribution

The dataset contains both fake and real news articles.

![Class distribution](figures/class_distribution.png)

---

## Models

### Naive Bayes

Naive Bayes is used as a simple baseline model for text classification.

Result:

```text
Accuracy: 0.9069
Balanced Accuracy: 0.9080
```

### Logistic Regression

Logistic Regression is used as a stronger linear classification model.

Result:

```text
Accuracy: 0.9940
Balanced Accuracy: 0.9939
```

---

## Model comparison

![Model comparison](figures/model_comparison.png)

| Model | Accuracy | Balanced Accuracy |
|---|---:|---:|
| Naive Bayes | 0.9069 | 0.9080 |
| Logistic Regression | 0.9940 | 0.9939 |

---

## Interpretation

The Logistic Regression model performs better than Naive Bayes on this dataset.

However, the very high accuracy should be interpreted carefully. The model probably learns differences in writing style, vocabulary, and source patterns between fake and real news articles.

It does not fact-check the content of the articles.

---

## Limitations

This project has several limitations:

- The model only learns from the dataset used.
- It does not verify whether an information is factually true.
- The dataset may contain source and writing-style biases.
- Results may be lower on real-world unseen news articles.
- The model classifies text similarity, not truth itself.

---

## Technologies used

- R
- tidyverse
- tm
- SnowballC
- caret
- e1071
- glmnet
- ggplot2

---

## How to run the project

Install the required R packages:

```r
install.packages("tidyverse")
install.packages("tm")
install.packages("SnowballC")
install.packages("caret")
install.packages("e1071")
install.packages("glmnet")
```

Then run the script from the repository root:

```r
source("fake-news-detector.R")
```

It samples 5,000 articles (`set.seed(123)`), builds the TF-IDF matrix, trains
both models and writes the figures into `figures/`.

### Checks

Fast checks that need no modelling packages — this is what CI runs on every push:

```bash
Rscript tests/test_data.R
```

They verify that the script still parses, that every `read.csv()` path resolves
with the exact capitalisation used in the code (a mismatch breaks on Linux while
passing on macOS), and that the dataset still has its expected shape.

---

## Results

The Logistic Regression model achieved the best performance:

```text
Accuracy: 99.40%
Balanced Accuracy: 99.39%
```

The Naive Bayes model achieved:

```text
Accuracy: 90.69%
Balanced Accuracy: 90.80%
```

---

## Conclusion

This project shows that a TF-IDF representation combined with machine learning models can classify fake and real news articles with strong performance on the selected dataset.

The best model is Logistic Regression, with an accuracy of **99.40%**.

---

## Credits

Dataset: the ISOT **Fake and Real News Dataset**, published on Kaggle as
[Fake News Detection Dataset](https://www.kaggle.com/datasets/bhavikjikadara/fake-news-detection)
and as
[fake-and-real-news-dataset](https://www.kaggle.com/datasets/clmentbisaillon/fake-and-real-news-dataset).

## License

[MIT](LICENSE) © 2026 Alban Gerschheimer. The dataset in `data/` keeps its own
Kaggle terms — see [DATA_LICENSE.md](DATA_LICENSE.md).

---

# Version française

## Détection de fake news avec R

Ce projet utilise le **traitement automatique du langage naturel** et le **machine learning** pour classer des articles de presse comme **FAKE** ou **REAL**.

Le projet est réalisé avec **R** et utilise une représentation textuelle en **TF-IDF** avec deux modèles de classification :

- Naive Bayes
- Régression logistique

---

## Objectif du projet

L’objectif de ce projet est de détecter les fake news à partir du contenu textuel des articles.

Le modèle ne vérifie pas directement les faits. Il apprend plutôt des patterns textuels à partir d’un dataset labellisé, puis prédit si un article ressemble davantage aux articles fake ou aux articles réels présents dans les données d’entraînement.

---

## Dataset

Le dataset utilisé est le **Fake and Real News Dataset** disponible sur Kaggle.

Le dataset original contient deux fichiers CSV :

```text
Fake.csv
True.csv
```

Une colonne `label` a été ajoutée manuellement :

```text
Fake.csv -> FAKE
True.csv -> REAL
```

Les deux fichiers sont versionnés dans ce repository : le projet tourne
directement après un clone, sans téléchargement Kaggle.

```text
data/
├── Fake.csv     23 481 articles
└── True.csv     21 417 articles
```

Soit **44 898 articles** au total. À noter : `data/` pèse environ 110 Mo, ce qui
rend le clone lent sur une mauvaise connexion.

#### Qualité des données

Le dataset brut n'est pas parfaitement propre : **630 lignes de `Fake.csv` et
1 ligne de `True.csv` ont un titre mais un corps vide.** Elles deviennent des
documents vides dans la matrice terme-document. `tests/test_data.R` fige ces
comptes, pour qu'un changement silencieux des données soit repéré.

---

## Structure du projet

```text
fake-news-detection-r/
├── data/
│   ├── Fake.csv
│   └── True.csv
├── figures/
│   ├── class_distribution.png
│   └── model_comparison.png
├── tests/
│   └── test_data.R
├── fake-news-detector.R
├── README.md
└── .gitignore
```

---

## Méthodologie

Le projet suit les étapes suivantes :

1. Charger les datasets fake et real
2. Ajouter les labels à chaque dataset
3. Fusionner les deux datasets
4. Nettoyer les textes
5. Créer un échantillon de 5000 articles
6. Transformer les textes avec TF-IDF
7. Entraîner un modèle Naive Bayes
8. Entraîner un modèle de régression logistique
9. Comparer les performances des modèles

---

## Prétraitement du texte

Le nettoyage du texte comprend :

- Passage en minuscules
- Suppression de la ponctuation
- Suppression des chiffres
- Suppression des stopwords anglais
- Suppression des espaces inutiles

---

## Répartition des classes

Le dataset contient des articles fake et des articles réels.

![Répartition des classes](figures/class_distribution.png)

---

## Modèles utilisés

### Naive Bayes

Naive Bayes est utilisé comme modèle de base pour la classification de texte.

Résultat :

```text
Accuracy: 0.9069
Balanced Accuracy: 0.9080
```

### Régression logistique

La régression logistique est utilisée comme modèle linéaire plus avancé.

Résultat :

```text
Accuracy: 0.9940
Balanced Accuracy: 0.9939
```

---

## Comparaison des modèles

![Comparaison des modèles](figures/model_comparison.png)

| Modèle | Accuracy | Balanced Accuracy |
|---|---:|---:|
| Naive Bayes | 0.9069 | 0.9080 |
| Régression logistique | 0.9940 | 0.9939 |

---

## Interprétation

Le modèle de régression logistique obtient de meilleurs résultats que Naive Bayes sur ce dataset.

Cependant, le score très élevé doit être interprété avec prudence. Le modèle apprend probablement des différences de style d’écriture, de vocabulaire et de sources entre les articles fake et les articles réels.

Il ne vérifie pas factuellement le contenu des articles.

---

## Limites

Ce projet possède plusieurs limites :

- Le modèle apprend uniquement à partir du dataset utilisé.
- Il ne vérifie pas si une information est réellement vraie.
- Le dataset peut contenir des biais liés aux sources ou au style d’écriture.
- Les résultats peuvent être moins bons sur des articles récents ou extérieurs au dataset.
- Le modèle classe une similarité textuelle, pas la vérité elle-même.

---

## Technologies utilisées

- R
- tidyverse
- tm
- SnowballC
- caret
- e1071
- glmnet
- ggplot2

---

## Comment exécuter le projet

Installer les packages R nécessaires :

```r
install.packages("tidyverse")
install.packages("tm")
install.packages("SnowballC")
install.packages("caret")
install.packages("e1071")
install.packages("glmnet")
```

Puis exécuter le script depuis la racine du repository :

```r
source("fake-news-detector.R")
```

Il échantillonne 5 000 articles (`set.seed(123)`), construit la matrice TF-IDF,
entraîne les deux modèles et écrit les figures dans `figures/`.

### Vérifications

Des vérifications rapides, sans les packages de modélisation — c'est ce que la CI
exécute à chaque push :

```bash
Rscript tests/test_data.R
```

Elles contrôlent que le script se parse toujours, que chaque chemin `read.csv()`
existe avec exactement la casse utilisée dans le code (une différence casse le
projet sous Linux tout en passant sous macOS), et que le dataset a toujours la
forme attendue.

---

## Résultats

Le modèle de régression logistique obtient les meilleures performances :

```text
Accuracy: 99.40%
Balanced Accuracy: 99.39%
```

Le modèle Naive Bayes obtient :

```text
Accuracy: 90.69%
Balanced Accuracy: 90.80%
```

---

## Conclusion

Ce projet montre qu’une représentation TF-IDF combinée à des modèles de machine learning permet de classifier des articles fake et real avec de bonnes performances sur le dataset utilisé.

Le meilleur modèle est la régression logistique, avec une accuracy de **99.40%**.

---

## Crédits

Dataset : le **Fake and Real News Dataset** de l'ISOT, publié sur Kaggle sous
[Fake News Detection Dataset](https://www.kaggle.com/datasets/bhavikjikadara/fake-news-detection)
et sous
[fake-and-real-news-dataset](https://www.kaggle.com/datasets/clmentbisaillon/fake-and-real-news-dataset).

## Licence

[MIT](LICENSE) © 2026 Alban Gerschheimer. Le dataset de `data/` conserve ses
propres conditions Kaggle — voir [DATA_LICENSE.md](DATA_LICENSE.md).
