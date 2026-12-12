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

# Main figure: bar chart of the two proportions -------------------------------
fig1 <- ggplot(group_summary, aes(x = speed, y = percent, fill = speed)) +
  geom_col(width = 0.55, colour = "grey20") +
  geom_text(aes(label = paste0(avg_30_plus, " of ", batsmen, "\n(", percent, "%)")),
            vjust = -0.3, size = 4) +
  scale_fill_manual(values = c("Faster scorers" = "#2c7fb8",
                               "Slower scorers" = "#a1dab4")) +
  scale_y_continuous(limits = c(0, 60), breaks = seq(0, 60, 10)) +
  labs(title = "IPL batsmen with a batting average of 30 or more, by scoring speed",
       x = "Strike rate group (split at the median strike rate of 130.64)",
       y = "Batsmen averaging 30 or more (%)") +
  theme_bw() +
  theme(legend.position = "none")
ggsave("fig1_bar_proportions.png", plot = fig1,
       width = 8, height = 5, dpi = 300, bg = "white")

# Extra figure: where each batsman sits against both cut-offs -----------------
cell_counts <- tibble(
  x = c(118, 160, 118, 160),
  y = c(47, 47, 12, 12),
  label = c("Slower, 30+: 15", "Faster, 30+: 31",
            "Slower, below 30: 52", "Faster, below 30: 37"))

fig2 <- ggplot(batsmen, aes(x = SR, y = Avg, colour = speed)) +
  geom_point(size = 2, alpha = 0.8) +
  geom_vline(xintercept = sr_median, linetype = "dashed") +
  geom_hline(yintercept = 30, linetype = "dashed") +
  geom_text(data = cell_counts, aes(x = x, y = y, label = label),
            inherit.aes = FALSE, size = 3.5) +
  scale_colour_manual(values = c("Faster scorers" = "#2c7fb8",
                                 "Slower scorers" = "#41ab5d")) +
  scale_x_continuous(limits = c(100, 180)) +
  scale_y_continuous(limits = c(5, 55)) +
  labs(title = "Batting average against strike rate for 135 IPL batsmen",
       x = "Strike rate (runs per 100 balls)",
       y = "Batting average (runs per dismissal)",
       colour = "Strike rate group") +
  theme_bw()
ggsave("fig2_average_vs_strike_rate.png", plot = fig2,
       width = 8, height = 5, dpi = 300, bg = "white")

# Hypothesis test ---------------------------------------------------------------
# H0: the proportion averaging 30+ is the same in both groups
# H1: the proportions differ. Chi-squared test of independence, alpha = 0.05
test_result <- chisq.test(speed_table)
print(test_result)

cat("Expected counts (all should be 5 or more):\n")
print(round(test_result$expected, 1))

if (test_result$p.value < 0.05) {
  cat("\nThe p-value is below 0.05, so H0 is rejected.\n")
} else {
  cat("\nThe p-value is not below 0.05, so H0 is not rejected.\n")
}
