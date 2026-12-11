
# To plot mitogenome metrics
library(ggplot2)
library(dplyr)
library(tidyr)
library(rio)
library(forcats)
library(ggtext)

# Read the data
data <- read.csv("***")

# Rename problematic columns
data <- data %>%
  rename(
    AT_content = 'AT.',
    AT_skew = 'AT_skew',
    GC_skew = 'GC_skew',
    Species = 'Genome'
  )

# Pivot data into long format
data_long <- data %>%
  pivot_longer(cols = c(AT_skew, GC_skew, AT_content),
               names_to = "Metric",
               values_to = "Value")

# Replace IDs with lineage names
data_long <- data_long %>%
  mutate(Species = recode(Species,
                          "Asp092" = "Lineage 1",
                          "Asp070" = "Lineage 2",
                          "Asp024" = "Lineage 3"))

# Set a consistent gene order on the X-axis
data_long <- data_long %>%
  mutate(Gene = factor(Gene, levels = unique(Gene)))

# Data frame for geom_hline
reference_lines <- data.frame(
  Metric = c("AT_skew", "GC_skew"),
  yintercept = 0
)

# Generate plot with colors and line types
ggplot(data_long, aes(Gene, Value, color = Species, group = Species, linetype = Species)) +
  geom_line(linewidth = 0.8) +
  geom_point(size = 2) +
  facet_wrap(~ Metric, ncol = 1, scales = "free_y",
             labeller = as_labeller(c(
               "AT_skew" = "AT-skew",
               "GC_skew" = "GC-skew",
               "AT_content" = "AT content (%)"
             ))) +
  geom_hline(data = reference_lines, aes(yintercept = yintercept),
             linetype = "dashed") +
  scale_color_manual(values = c(
    "Lineage 1" = "#fc0000",
    "Lineage 2" = "#00ffff",
    "Lineage 3" = "#0000ff"
  )) +
  scale_linetype_manual(values = c(
    "Lineage 1" = "dotted",
    "Lineage 2" = "solid",
    "Lineage 3" = "longdash"
  )) +
  theme_bw() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    strip.text = element_text(size = 12, face = "bold"),
    legend.text = element_text(face = "plain"),
    legend.title = element_text(face = "bold")
  )
