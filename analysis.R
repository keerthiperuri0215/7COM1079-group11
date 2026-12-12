# analysis.R
# 7COM1079 Team Research and Development Project - Group 11
# Dataset ds099: All-Time Best Batsman (IPL career batting records)
# RQ: Is the proportion of batsmen with a batting average of 30 or more
#     different between faster-scoring and slower-scoring IPL batsmen?
# Run with: Rscript analysis.R > Rscript.log 2>&1

library(tidyverse)

# Read the data ---------------------------------------------------------------
batsmen <- read_csv("All-Time-Best-Batsman.csv", show_col_types = FALSE)

# Tidy up ---------------------------------------------------------------------
# One team code is misspelt ("PKBS" instead of "PBKS")
batsmen <- batsmen %>%
  mutate(Team = recode(Team, "PKBS" = "PBKS"))

cat("Batsmen in the data:", nrow(batsmen), "\n")
cat("Missing values:", sum(is.na(batsmen)), "\n\n")

