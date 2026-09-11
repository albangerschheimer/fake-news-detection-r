#!/usr/bin/env Rscript
# Quick checks on the script + data, no model needed.
# Run from project root: Rscript tests/test_data.R

n_fail <- 0

check <- function(name, expr) {
  ok <- tryCatch(isTRUE(expr), error = function(e) {
    message("  error: ", conditionMessage(e))
    FALSE
  })
  cat(if (ok) "ok  " else "FAIL", name, "\n")
  if (!ok) n_fail <<- n_fail + 1
}

## script
check("script parses", { parse("fake-news-detector.R"); TRUE })


src <- readLines("fake-news-detector.R", warn = FALSE)
paths <- unique(unlist(regmatches(src, gregexpr('(?<=read\\.csv\\(")[^"]+', src, perl = TRUE))))

check("found read.csv calls", length(paths) > 0)
for (p in paths) {
  check(paste("case matches:", p), basename(p) %in% list.files(dirname(p)))
}

## data
cols <- c("title", "text", "subject", "date")
fake <- read.csv("data/Fake.csv", stringsAsFactors = FALSE)
true <- read.csv("data/True.csv", stringsAsFactors = FALSE)

check("Fake.csv columns", identical(names(fake), cols))
check("True.csv columns", identical(names(true), cols))
check("Fake.csv: 23481 rows", nrow(fake) == 23481)
check("True.csv: 21417 rows", nrow(true) == 21417)
check("no NA in text", !anyNA(fake$text) && !anyNA(true$text))

# some fake articles have a title but empty text (see README)
# if these counts change, the csv changed
empty_fake <- sum(trimws(fake$text) == "")
empty_true <- sum(trimws(true$text) == "")
check("630 empty texts in Fake.csv", empty_fake == 630)
check("1 empty text in True.csv", empty_true == 1)

if (n_fail > 0) {
  cat("\n", n_fail, " check(s) failed\n", sep = "")
  quit(status = 1)
}
cat("\nall good\n")
