library(tidyverse)
library(tm)
library(SnowballC)
library(caret)
library(e1071)
library(glmnet)

set.seed(123)

fake <- read.csv("data/Fake.csv", stringsAsFactors = FALSE)
true <- read.csv("data/True.csv", stringsAsFactors = FALSE)

fake$label <- "FAKE"
true$label <- "REAL"

news <- bind_rows(fake, true)

dim(news)
head(news)
table(news$label)

ggplot(news, aes(x = label)) +
  geom_bar() +
  labs(
    title = "Répartition des articles Fake et Real",
    x = "Type d'article",
    y = "Nombre d'articles"
  )

clean_text <- function(text) {
  text <- tolower(text)
  text <- removePunctuation(text)
  text <- removeNumbers(text)
  text <- removeWords(text, stopwords("english"))
  text <- stripWhitespace(text)
  return(text)
}

news$text_clean <- clean_text(news$text)

head(news$text_clean)

news_small <- news %>%
  sample_n(5000)

table(news_small$label)

corpus <- Corpus(VectorSource(news_small$text_clean))

dtm <- DocumentTermMatrix(
  corpus,
  control = list(weighting = weightTfIdf)
)

dtm

dtm_sparse <- removeSparseTerms(dtm, 0.99)

dtm_sparse

tfidf_data <- as.data.frame(as.matrix(dtm_sparse))
tfidf_data$label <- as.factor(news_small$label)

dim(tfidf_data)
table(tfidf_data$label)

index <- createDataPartition(tfidf_data$label, p = 0.8, list = FALSE)

train_data <- tfidf_data[index, ]
test_data <- tfidf_data[-index, ]

dim(train_data)
dim(test_data)

model_nb <- naiveBayes(label ~ ., data = train_data)

pred_nb <- predict(model_nb, test_data)

cm_nb <- confusionMatrix(pred_nb, test_data$label)

cm_nb

x_train <- as.matrix(train_data[, -ncol(train_data)])
y_train <- train_data$label

x_test <- as.matrix(test_data[, -ncol(test_data)])
y_test <- test_data$label

model_log <- cv.glmnet(
  x_train,
  y_train,
  family = "binomial",
  alpha = 1
)

pred_log <- predict(
  model_log,
  newx = x_test,
  s = "lambda.min",
  type = "class"
)

pred_log <- as.factor(pred_log)

cm_log <- confusionMatrix(pred_log, y_test)

cm_log

results <- data.frame(
  Model = c("Naive Bayes", "Logistic Regression"),
  Accuracy = c(
    round(as.numeric(cm_nb$overall["Accuracy"]), 4),
    round(as.numeric(cm_log$overall["Accuracy"]), 4)
  ),
  Balanced_Accuracy = c(
    round(as.numeric(cm_nb$byClass["Balanced Accuracy"]), 4),
    round(as.numeric(cm_log$byClass["Balanced Accuracy"]), 4)
  )
)

results

ggplot(results, aes(x = Model, y = Accuracy)) +
  geom_col() +
  labs(
    title = "Comparaison des modèles",
    x = "Modèle",
    y = "Accuracy"
  )

dir.create("figures", showWarnings = FALSE)

plot_distribution <- ggplot(news, aes(x = label)) +
  geom_bar() +
  labs(
    title = "Répartition des articles Fake et Real",
    x = "Type d'article",
    y = "Nombre d'articles"
  )

plot_distribution

ggsave(
  filename = "figures/class_distribution.png",
  plot = plot_distribution,
  width = 7,
  height = 5,
  dpi = 300
)

plot_results <- ggplot(results, aes(x = Model, y = Accuracy)) +
  geom_col() +
  labs(
    title = "Comparaison des modèles",
    x = "Modèle",
    y = "Accuracy"
  )

plot_results

ggsave(
  filename = "figures/model_comparison.png",
  plot = plot_results,
  width = 7,
  height = 5,
  dpi = 300
)