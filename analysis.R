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

# Build the two groups --------------------------------------------------------
# Scoring speed: split at the median strike rate
# Consistency: batting average of 30 or more
sr_median <- median(batsmen$SR)
cat("Median strike rate:", sr_median, "\n\n")

batsmen <- batsmen %>%
  mutate(speed = if_else(SR >= sr_median, "Faster scorers", "Slower scorers"),
         speed = factor(speed, levels = c("Faster scorers", "Slower scorers")),
         average_band = if_else(Avg >= 30, "Average 30 or more", "Average below 30"),
         average_band = factor(average_band,
                               levels = c("Average 30 or more", "Average below 30")))

# Contingency table (supplementary table) -------------------------------------
speed_table <- table(Strike_rate_group = batsmen$speed,
                     Batting_average = batsmen$average_band)
print(addmargins(speed_table))

# Share of each group averaging 30 or more
group_summary <- batsmen %>%
  group_by(speed) %>%
  summarise(batsmen = n(),
            avg_30_plus = sum(Avg >= 30),
            percent = round(100 * avg_30_plus / batsmen, 1))
print(group_summary)

