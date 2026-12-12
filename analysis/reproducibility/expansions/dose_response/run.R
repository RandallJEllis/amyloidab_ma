#!/usr/bin/env Rscript

suppressPackageStartupMessages(library(ggplot2))

args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) <= 1)
out <- if (length(args)) args[[1]] else "results"

arms <- read.csv("data/arms.csv", na.strings = "", fileEncoding = "UTF-8")
comparisons <- read.csv("data/comparisons.csv", fileEncoding = "UTF-8")
bars <- read.csv("data/pet_error_bars.csv", fileEncoding = "UTF-8")

stopifnot(!anyDuplicated(arms[c("trial", "arm", "endpoint", "visit")]),
  !anyDuplicated(comparisons$comparison),
  !anyDuplicated(bars[c("trial", "arm", "visit")]),
  all(arms$n_at_visit > 1),
  all(is.na(arms$arm_se) | arms$arm_se > 0),
  all(comparisons$lower_arm != comparisons$higher_arm),
  all(comparisons$lower_arm != "placebo" & comparisons$higher_arm != "placebo"),
  all(bars$axis_top_cl > bars$axis_bottom_cl),
  all(bars$axis_top_y < bars$bar_top_y & bars$bar_top_y < bars$bar_bottom_y &
    bars$bar_bottom_y < bars$axis_bottom_y))

# Figure 4 plots adjusted arm means with +/-1 SE bars. Its right axis is in
# Centiloids. Convert half the cap-to-cap height to the same units.
pet_rows <- which(arms$endpoint == "Amyloid PET" & arms$unit == "Centiloids")
bar_rows <- pet_rows[match(with(bars, paste(trial, arm, visit)),
  with(arms[pet_rows, ], paste(trial, arm, visit)))]
stopifnot(!anyNA(bar_rows), all(is.na(arms$arm_se[bar_rows])))
arms$se_source <- ifelse(is.na(arms$arm_se), "unavailable", "reported")
arms$arm_se[bar_rows] <- with(bars, (bar_bottom_y - bar_top_y) / 2 *
  (axis_top_cl - axis_bottom_cl) / (axis_bottom_y - axis_top_y))
arms$se_source[bar_rows] <- "figure error bar"

contrasts <- do.call(rbind, lapply(seq_len(nrow(comparisons)), function(i) {
  pair <- comparisons[i, ]
  lower <- subset(arms, trial == pair$trial & arm == pair$lower_arm)
  higher <- subset(arms, trial == pair$trial & arm == pair$higher_arm)
  lower_outcomes <- with(lower, paste(endpoint, visit))
  higher_outcomes <- with(higher, paste(endpoint, visit))
  stopifnot(setequal(lower_outcomes, higher_outcomes),
    all(c("Amyloid PET", "CDR-SB") %in% lower$endpoint))
  higher <- higher[match(lower_outcomes, higher_outcomes), ]
  stopifnot(all(lower$unit == higher$unit))

  # The common placebo cancels from the point contrast. Use the printed
  # placebo contrasts when available, and the adjusted arm means otherwise.
  from_placebo <- !is.na(higher$change_vs_placebo) & !is.na(lower$change_vs_placebo)
  estimate <- ifelse(from_placebo, higher$change_vs_placebo - lower$change_vs_placebo,
    higher$adjusted_change - lower$adjusted_change)
  stopifnot(all(is.finite(estimate)))

  cbind(pair[rep(1, nrow(lower)), ], data.frame(endpoint = lower$endpoint,
    visit = lower$visit, unit = lower$unit, estimate = estimate,
    estimate_source = ifelse(from_placebo, "difference of placebo contrasts",
      "difference of arm means"),
    lower_arm_se = lower$arm_se, higher_arm_se = higher$arm_se,
    lower_arm_se_source = lower$se_source, higher_arm_se_source = higher$se_source,
    lower_arm_n_at_visit = lower$n_at_visit, higher_arm_n_at_visit = higher$n_at_visit))
}))

z <- qnorm(.975)
rho_grid <- c(-.25, 0, .25, .5)
sensitivity <- do.call(rbind, lapply(rho_grid, function(rho) {
  # Correlation between the fitted active-arm means, whose covariance is
  # unpublished. This is distinct from the shared-placebo correlation.
  se <- with(contrasts, sqrt(higher_arm_se^2 + lower_arm_se^2 -
    2 * rho * higher_arm_se * lower_arm_se))
  data.frame(contrasts, rho = rho, se = se,
    ci_lower = contrasts$estimate - z * se, ci_upper = contrasts$estimate + z * se)
}))
main <- subset(sensitivity, rho == 0)
dir.create(out, recursive = TRUE, showWarnings = FALSE)
write.csv(main, file.path(out, "dose_contrasts.csv"), row.names = FALSE, na = "")
write.csv(sensitivity, file.path(out, "correlation_sensitivity.csv"), row.names = FALSE, na = "")

# Display 18-month results in native units. Reverse the PET sign for display
# so positive numbers read as additional plaque removed by the higher regimen.
plot_data <- subset(main, endpoint %in% c("Amyloid PET", "CDR-SB") & visit != "Week 54")
pet <- plot_data$endpoint == "Amyloid PET"
plot_data$x <- ifelse(pet, -plot_data$estimate, plot_data$estimate)
plot_data$xmin <- ifelse(pet, -plot_data$ci_upper, plot_data$ci_lower)
plot_data$xmax <- ifelse(pet, -plot_data$ci_lower, plot_data$ci_upper)
panels <- c("Extra plaque removed\nCentiloids", "CDR-SB difference\nNegative values favor higher regimen")
plot_data$panel <- factor(ifelse(pet, panels[1], panels[2]), levels = panels)
row_labels <- with(comparisons, paste0(trial, "  |  ", regimen_comparison,
  ifelse(highest_regimen_restriction, " *", "")))
plot_data$row <- factor(plot_data$comparison, levels = rev(comparisons$comparison),
  labels = rev(row_labels))

figure <- ggplot(plot_data, aes(x = x, y = row)) +
  geom_vline(xintercept = 0, linetype = "dashed", linewidth = .4, colour = "#7B8793") +
  geom_linerange(aes(xmin = xmin, xmax = xmax), orientation = "y", linewidth = .75,
    colour = "#32617D") +
  geom_point(aes(shape = highest_regimen_restriction), size = 3, stroke = 1,
    colour = "#154963") +
  scale_shape_manual(values = c("FALSE" = 16, "TRUE" = 5), guide = "none") +
  facet_grid(cols = vars(panel), scales = "free_x") +
  labs(title = "More intensive regimens cleared more plaque",
    subtitle = "Aducanumab at week 78 and lecanemab at month 18",
    x = NULL, y = NULL,
    caption = paste("Bars show nominal 95% intervals assuming zero correlation between adjusted arm estimates.",
      "* Study 201 restricted eligibility for 10 mg/kg every two weeks during enrollment.", sep = "\n")) +
  theme_minimal(base_size = 12) +
  theme(plot.title = element_text(face = "bold", size = 18, colour = "#132839"),
    plot.subtitle = element_text(margin = margin(b = 12), colour = "#415568"),
    plot.caption = element_text(hjust = 0, margin = margin(t = 12), colour = "#415568"),
    plot.title.position = "plot", plot.caption.position = "plot",
    axis.text.y = element_text(colour = "#132839", margin = margin(r = 9)),
    strip.text = element_text(face = "bold", colour = "#132839", margin = margin(b = 10)),
    panel.grid.minor = element_blank(), panel.spacing.x = grid::unit(1.1, "lines"),
    plot.margin = margin(14, 20, 14, 14))

ggsave(file.path(out, "dose_response.png"), figure, width = 10.5, height = 4.5,
  dpi = 220, bg = "white")
