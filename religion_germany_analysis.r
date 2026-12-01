# ============================================================
# RELIGION IN GERMANY, 1981-2036
# Analysis of EVS and WVS trend files
# ============================================================

# 1. PACKAGES ------------------------------------------------

packages <- c("foreign", "dplyr", "tidyr", "ggplot2")

for (pkg in packages) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    install.packages(pkg)
  }
}

library(foreign)
library(dplyr)
library(tidyr)
library(ggplot2)


# 2. IMPORT DATA ---------------------------------------------

cat("Select the EVS file (ZA7503_v3-0-0.sav)\n")
evs_path <- file.choose()

evs <- foreign::read.spss(
  evs_path,
  use.value.labels = FALSE,
  to.data.frame = TRUE,
  max.value.labels = Inf,
  trim.factor.names = FALSE,
  trim_values = TRUE,
  reencode = NA
)

cat("Select the WVS file (Trends_VS_1981_2022_Spss_v4_1.sav)\n")
wvs_path <- file.choose()

wvs <- foreign::read.spss(
  wvs_path,
  use.value.labels = FALSE,
  to.data.frame = TRUE,
  max.value.labels = Inf,
  trim.factor.names = FALSE,
  trim_values = TRUE,
  reencode = NA
)

cat("EVS dimensions:", dim(evs), "\n")
cat("WVS dimensions:", dim(wvs), "\n")


# 3. SELECT GERMANY ------------------------------------------

evs_de <- evs[evs$S003 == 276, ]
wvs_de <- wvs[wvs$S003 == 276, ]

cat("EVS Germany:", nrow(evs_de), "\n")
cat("WVS Germany:", nrow(wvs_de), "\n")


# 4. PREPARE RELIGION VARIABLES ------------------------------

prepare_data <- function(data, source_name) {
  
  required <- c(
    "S003", "S020", "X002", "S017",
    "F025", "F028", "F050"
  )
  
  missing_vars <- setdiff(required, names(data))
  
  if (length(missing_vars) > 0) {
    stop(
      paste(
        "Missing variables:",
        paste(missing_vars, collapse = ", ")
      )
    )
  }
  
  data %>%
    transmute(
      source = source_name,
      year = as.numeric(S020),
      birth_year = as.numeric(X002),
      weight = as.numeric(S017),
      
      # Believing: belief in God
      believing = case_when(
        F050 == 1 ~ 1,
        F050 == 0 ~ 0,
        TRUE ~ NA_real_
      ),
      
      # Belonging: religious affiliation
      belonging = case_when(
        F025 == 0 ~ 0,
        F025 %in% 1:9 ~ 1,
        TRUE ~ NA_real_
      ),
      
      # Practice: attending services at least monthly
      practice = case_when(
        F028 %in% 1:3 ~ 1,
        F028 %in% 4:8 ~ 0,
        TRUE ~ NA_real_
      )
    )
}


# 5. COMBINE DATA --------------------------------------------

religion_data <- bind_rows(
  prepare_data(evs_de, "EVS"),
  prepare_data(wvs_de, "WVS")
)

religion_data <- religion_data %>%
  mutate(
    age = year - birth_year,
    
    cohort = case_when(
      birth_year <= 1945 ~ "Born before 1946",
      birth_year <= 1964 ~ "1946-1964",
      birth_year <= 1980 ~ "1965-1980",
      birth_year <= 1996 ~ "1981-1996",
      TRUE ~ "1997 onwards"
    )
  ) %>%
  filter(
    age >= 18,
    age <= 100,
    !is.na(weight),
    weight > 0
  )

cat("Total analytical cases:", nrow(religion_data), "\n")


# 6. WEIGHTED PERCENTAGE FUNCTION ----------------------------

weighted_percent <- function(x, w) {
  
  valid <- !is.na(x) & !is.na(w) & w > 0
  
  if (sum(valid) == 0) {
    return(NA_real_)
  }
  
  sum(x[valid] * w[valid]) /
    sum(w[valid]) * 100
}


# 7. RESULTS BY YEAR AND COHORT ------------------------------

religion_summary <- religion_data %>%
  group_by(source, year, cohort) %>%
  summarise(
    N = n(),
    
    N_believing = sum(!is.na(believing)),
    believing_pct = weighted_percent(believing, weight),
    
    N_belonging = sum(!is.na(belonging)),
    belonging_pct = weighted_percent(belonging, weight),
    
    N_practice = sum(!is.na(practice)),
    practice_pct = weighted_percent(practice, weight),
    
    .groups = "drop"
  ) %>%
  arrange(year, cohort)


# 8. ANNUAL SUMMARY ------------------------------------------

annual_summary <- religion_data %>%
  group_by(source, year) %>%
  summarise(
    N = n(),
    
    believing_N = sum(!is.na(believing)),
    believing = weighted_percent(believing, weight),
    
    belonging_N = sum(!is.na(belonging)),
    belonging = weighted_percent(belonging, weight),
    
    practice_N = sum(!is.na(practice)),
    practice = weighted_percent(practice, weight),
    
    .groups = "drop"
  ) %>%
  arrange(year)


# 9. VISUALISATION -------------------------------------------

annual_long <- annual_summary %>%
  pivot_longer(
    cols = c(believing, belonging, practice),
    names_to = "dimension",
    values_to = "percent"
  ) %>%
  mutate(
    dimension = recode(
      dimension,
      believing = "Believing - Belief in God",
      belonging = "Belonging - Religious affiliation",
      practice = "Practice - Monthly attendance"
    )
  )

p <- ggplot(
  annual_long,
  aes(
    x = year,
    y = percent,
    color = source,
    shape = source
  )
) +
  geom_line(
    aes(group = source),
    linewidth = 0.8,
    na.rm = TRUE
  ) +
  geom_point(size = 3, na.rm = TRUE) +
  facet_wrap(~dimension, ncol = 1) +
  scale_y_continuous(
    limits = c(0, 100),
    breaks = seq(0, 100, 20)
  ) +
  labs(
    title = "Religiosity in Germany, 1981-2018",
    subtitle = "EVS and WVS survey data",
    x = "Survey year",
    y = "Percentage (%)",
    color = "Data source",
    shape = "Data source"
  ) +
  theme_minimal()

print(p)

ggsave(
  "religion_trends_germany.png",
  plot = p,
  width = 9,
  height = 10,
  dpi = 300
)


# 10. BACK-CAST: PREDICT 2017 AND 2018 -----------------------

metrics <- data.frame(
  dimension = c("Believing", "Belonging", "Practice"),
  value_col = c("believing", "belonging", "practice")
)

backtest_corrected <- do.call(
  rbind,
  lapply(1:nrow(metrics), function(i) {
    
    spec <- metrics[i, ]
    
    train <- annual_summary %>%
      filter(
        year <= 2013,
        !is.na(.data[[spec$value_col]])
      ) %>%
      mutate(
        source = factor(source),
        year_c = year - 2000
      )
    
    test <- annual_summary %>%
      filter(
        year > 2013,
        !is.na(.data[[spec$value_col]])
      ) %>%
      mutate(
        source = factor(
          source,
          levels = levels(train$source)
        ),
        year_c = year - 2000
      )
    
    model <- lm(
      as.formula(
        paste(spec$value_col, "~ year_c + source")
      ),
      data = train
    )
    
    pred <- predict(
      model,
      newdata = test,
      interval = "prediction",
      level = 0.80
    )
    
    data.frame(
      dimension = spec$dimension,
      source = test$source,
      year = test$year,
      actual = test[[spec$value_col]],
      predicted = pred[, "fit"],
      lower_80 = pred[, "lwr"],
      upper_80 = pred[, "upr"],
      error = test[[spec$value_col]] - pred[, "fit"]
    )
  })
)

backcast_error <- backtest_corrected %>%
  group_by(dimension) %>%
  summarise(
    MAE = mean(abs(error)),
    RMSE = sqrt(mean(error^2)),
    .groups = "drop"
  )


# 11. FORECAST TO 2036 ---------------------------------------

forecast_by_source <- do.call(
  rbind,
  lapply(1:nrow(metrics), function(i) {
    
    spec <- metrics[i, ]
    
    d <- annual_summary %>%
      filter(!is.na(.data[[spec$value_col]])) %>%
      mutate(
        source = factor(source),
        year_c = year - 2000
      )
    
    model <- lm(
      as.formula(
        paste(spec$value_col, "~ year_c + source")
      ),
      data = d
    )
    
    future <- data.frame(
      year_c = c(36, 36),
      source = factor(
        c("EVS", "WVS"),
        levels = levels(d$source)
      )
    )
    
    p80 <- predict(
      model,
      future,
      interval = "prediction",
      level = 0.80
    )
    
    p95 <- predict(
      model,
      future,
      interval = "prediction",
      level = 0.95
    )
    
    data.frame(
      dimension = spec$dimension,
      source = future$source,
      forecast = p80[, "fit"],
      lower80 = p80[, "lwr"],
      upper80 = p80[, "upr"],
      lower95 = p95[, "lwr"],
      upper95 = p95[, "upr"]
    )
  })
)

forecast_corrected <- forecast_by_source %>%
  group_by(dimension) %>%
  summarise(
    forecast_2036 = mean(forecast),
    
    lower_80 = max(0, min(lower80)),
    upper_80 = min(100, max(upper80)),
    
    lower_95 = max(0, min(lower95)),
    upper_95 = min(100, max(upper95)),
    
    .groups = "drop"
  )


# 12. FORECAST GRAPH -----------------------------------------

forecast_plot <- ggplot(
  forecast_corrected,
  aes(
    x = reorder(dimension, forecast_2036),
    y = forecast_2036
  )
) +
  geom_pointrange(
    aes(
      ymin = lower_80,
      ymax = upper_80
    ),
    linewidth = 0.8
  ) +
  coord_flip() +
  scale_y_continuous(
    limits = c(0, 100),
    breaks = seq(0, 100, 20)
  ) +
  labs(
    title = "Projected religiosity in Germany, 2036",
    subtitle = "Point forecasts and approximate 80% prediction intervals",
    x = "Dimension",
    y = "Percentage (%)"
  ) +
  theme_minimal()

print(forecast_plot)

ggsave(
  "forecast_2036.png",
  plot = forecast_plot,
  width = 9,
  height = 5,
  dpi = 300
)


# 13. EXPORT RESULTS -----------------------------------------

write.csv(
  annual_summary,
  "annual_summary.csv",
  row.names = FALSE
)

write.csv(
  religion_summary,
  "cohort_summary.csv",
  row.names = FALSE
)

write.csv(
  backtest_corrected,
  "backcast_results.csv",
  row.names = FALSE
)

write.csv(
  backcast_error,
  "backcast_error.csv",
  row.names = FALSE
)

write.csv(
  forecast_corrected,
  "forecast_2036.csv",
  row.names = FALSE
)

write.csv(
  forecast_by_source,
  "forecast_by_source.csv",
  row.names = FALSE
)


# 14. FINAL OUTPUT -------------------------------------------

cat("\n===== ANNUAL SUMMARY =====\n")
print(annual_summary, n = Inf)

cat("\n===== COHORT SUMMARY =====\n")
print(religion_summary, n = Inf)

cat("\n===== BACK-CAST RESULTS =====\n")
print(backtest_corrected)

cat("\n===== BACK-CAST ERROR =====\n")
print(backcast_error)

cat("\n===== FORECAST FOR 2036 =====\n")
print(forecast_corrected)

cat("\nAll analysis files have been saved in:\n")
cat(getwd(), "\n")