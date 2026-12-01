# Religion in Germany, 2036
## EVS and WVS Survey Analysis

### Project overview

This project examines changes in three dimensions of religiosity in Germany:

- **Believing:** belief in God.
- **Belonging:** affiliation with a religious denomination.
- **Practice:** attendance at religious services at least once a month.

The main research question is:

**How might religious belief, religious belonging, and religious practice in Germany develop by 2036?**

The analysis uses data from the European Values Study (EVS) Trend File 1981–2017 and the World Values Survey (WVS) Trend File 1981–2022.

### Data and sample

The analysis uses the following files:

- EVS Trend File 1981–2017, ZA7503, version 3.0.0.
- WVS Trend File 1981–2022, version 4.1.0.

Germany was selected using country code S003 = 276.

After filtering for respondents aged 18–100 with valid positive sample weights, the analytical sample contains **18,636 respondents**:

- EVS: 10,981 respondents.
- WVS: 7,655 respondents.

The surveys included in the analysis took place in 1981, 1990, 1997, 1999, 2006, 2008, 2013, 2017, and 2018.

The two source datasets were read separately in R. The selected harmonised variables were then combined into one analytical dataset. This project does not reconstruct the complete official 838-variable IVS file.

### Measures and operationalisation

| Dimension | Variable | Operationalisation |
|---|---|---|
| Believing | F050 | 1 = believes in God; 0 = does not believe |
| Belonging | F025 | 1–9 = religious affiliation; 0 = no affiliation |
| Practice | F028 | 1–3 = attends religious services at least monthly; 4–8 = less often or never |

Weighted percentages were calculated using S017, excluding missing responses and non-positive weights.

Respondents were grouped by year of birth:

- Born before 1946
- 1946–1964
- 1965–1980
- 1981–1996
- 1997 onwards

### Main findings

The descriptive results suggest a decline in religiosity over the analysed period, particularly in regular religious service attendance.

In 1981, the weighted percentage of respondents believing in God was 81.8%, compared with 63.3% in the 2017 EVS survey and 59.3% in the 2018 WVS survey.

Religious service attendance at least monthly decreased from 37.4% in 1981 to approximately 19% in 2017–2018.

Religious belonging also shows a downward pattern, although differences in how this question was asked in EVS and WVS make direct comparisons less reliable.

### Forecast to 2036

A simple linear regression model was used to project each dimension to 2036. The model includes survey year and data source (EVS or WVS).

| Dimension | Point forecast | Approximate 80% range | Approximate 95% range |
|---|---:|---:|---:|
| Believing | 55.7% | 36.9–76.3% | 25.8–88.6% |
| Belonging | 57.6% | 33.7–83.8% | 21.4–97.7% |
| Practice | 11.8% | 1.2–23.3% | 0–29.4% |

These are exploratory model-based projections, not certain predictions. The ranges represent the envelope of source-specific prediction intervals, clipped to the possible 0–100% scale.

### Back-casting and model evaluation

The model was trained on survey observations up to 2013 and tested against the 2017 EVS and 2018 WVS results.

| Dimension | MAE | RMSE |
|---|---:|---:|
| Believing | 2.82 | 3.36 |
| Belonging | 9.49 | 9.53 |
| Practice | 3.61 | 4.00 |

The model predicted belief and practice more accurately than religious belonging. This supports a more cautious interpretation of the belonging forecast.

### Limitations

1. The EVS 1981 German sample represents West Germany, not the whole territory of reunified Germany.
2. Regional identifiers allowing a consistent East–West comparison were not available in the selected files.
3. The WVS 2006 German sample has no valid responses for F050. This year was therefore excluded from the belief calculation rather than treated as zero.
4. F025 is not fully comparable between EVS and WVS. In EVS, respondents were explicitly asked whether they belonged to a denomination; in WVS, non-belonging was coded only when respondents mentioned it spontaneously.
5. The youngest birth cohort contains relatively few respondents, so its estimates are less stable.
6. EVS and WVS are repeated cross-sectional surveys, not a panel following the same individuals over time.
7. The forecast extrapolates a simple linear trend beyond the observed period. Social, demographic, political, and cultural changes may produce different outcomes.

### Files in this repository

- `religion_germany_analysis.R` — R script for data preparation, analysis, charts, back-casting, and forecasting.
- `religion_trends_germany.png` — historical trend charts.
- `annual_summary.csv` — weighted results by survey year.
- `cohort_summary.csv` — results by survey year and birth cohort.
- `backcast_results.csv` — predicted and observed values for the holdout years.
- `forecast_2036.csv` — aggregated 2036 projections.
- `forecast_by_source.csv` — source-specific projections.

### Data sources

**European Values Study (2022).** EVS Trend File 1981–2017, ZA7503, version 3.0.0. GESIS Data Archive. https://doi.org/10.4232/1.14021

**Haerpfer, C. et al. (eds.) (2022).** World Values Survey Trend File 1981–2022, version 4.1.0. https://doi.org/10.14281/18241.27

Additional documentation:

- [GESIS: EVS Trend File 1981–2017](https://www.gesis.org/en/european-values-study/data-and-documentation/evs-trend-file-1981-2017)
- [World Values Survey: EVS/WVS Trend File 1981–2022](https://www.worldvaluessurvey.org/WVSEVStrend.jsp)
- [GESIS: Integrated Values Surveys](https://www.gesis.org/en/european-values-study/data-and-documentation/integrated-values-surveys-ivs-1981-2022)

Raw survey data are not included in this repository.
