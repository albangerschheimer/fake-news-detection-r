# Fake News Detection Using R

## Language / Langue

- [English](#english-version)
- [Français](#version-française)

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

The dataset is not included in this repository.

To run the project, download the dataset from Kaggle and place the files inside a `data/` folder:

```text
data/
├── Fake.csv
└── True.csv
```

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

Then run the script:

```r
source("fake-news-detector.R")
```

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

Dataset: [Fake News Detection Dataset - Kaggle](https://www.kaggle.com/datasets/bhavikjikadara/fake-news-detection)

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

Le dataset n’est pas inclus dans ce repository.

Pour exécuter le projet, il faut télécharger le dataset depuis Kaggle et placer les fichiers dans un dossier `data/` :

```text
data/
├── Fake.csv
└── True.csv
```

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

Puis exécuter le script :

```r
source("fake-news-detector.R")
```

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
