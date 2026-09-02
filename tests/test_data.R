#!/usr/bin/env Rscript
# Fast checks that run without the modelling stack.
#
# They catch the failures that actually bite: a script that no longer parses,
# and data paths that only resolve on a case-insensitive filesystem (macOS,
# Windows) while breaking on Linux.
#
#   Rscript tests/test_data.R

failures <- 0

check <- function(label, expr) {
  ok <- isTRUE(tryCatch(expr, error = function(e) {
    message("    ", conditionMessage(e))
    FALSE
  }))
  cat(if (ok) "PASS  " else "FAIL  ", label, "\n", sep = "")
  if (!ok) failures <<- failures + 1
  invisible(ok)
}

cat("Analysis script\n")

check("fake-news-detector.R parses", {
  invisible(parse("fake-news-detector.R"))
  TRUE
})

# Every read.csv path in the script must exist exactly as written, with the
# same capitalisation. On Linux a mismatch is a hard error.
script <- readLines("fake-news-detector.R", warn = FALSE)
paths <- regmatches(script, gregexpr('(?<=read\\.csv\\(")[^"]+', script, perl = TRUE))
paths <- unique(unlist(paths))

check("the script reads at least one data file", length(paths) > 0)

for (path in paths) {
  check(paste0("`", path, "` exists with that exact case"), path %in% list.files(
    dirname(path), full.names = TRUE
  ) || path %in% file.path(dirname(path), list.files(dirname(path))))
}

cat("\nDataset\n")

expected_columns <- c("title", "text", "subject", "date")

fake <- read.csv("data/Fake.csv", stringsAsFactors = FALSE)
true <- read.csv("data/True.csv", stringsAsFactors = FALSE)

check("Fake.csv has the expected columns", identical(names(fake), expected_columns))
check("True.csv has the expected columns", identical(names(true), expected_columns))
check("Fake.csv has 23,481 articles", nrow(fake) == 23481L)
check("True.csv has 21,417 articles", nrow(true) == 21417L)
check("no missing values in the text column", !any(is.na(fake$text), is.na(true$text)))
check("the two sets total 44,898 articles", nrow(fake) + nrow(true) == 44898L)

# Known data-quality issue, documented in the README: a batch of Fake.csv rows
# carries a title but an empty body. Pinning the count means a silent change to
# the data is noticed.
empty_fake <- sum(!nzchar(trimws(fake$text)))
empty_true <- sum(!nzchar(trimws(true$text)))
cat("      (empty bodies: ", empty_fake, " fake, ", empty_true, " real)\n", sep = "")
check("630 empty bodies in Fake.csv", empty_fake == 630L)
check("1 empty body in True.csv", empty_true == 1L)

cat("\n")
if (failures > 0) {
  cat(failures, "check(s) failed\n")
  quit(status = 1)
}
cat("All checks passed\n")
