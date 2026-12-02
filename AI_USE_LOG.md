# AI Use Log

## 1. AI Tool, Model, Tier and Date

- **AI tool:** ChatGPT (OpenAI)
- **Model:** GPT-6
- **Subscription tier:** Free
- **Platform:** ChatGPT web application
- **Dates of use:** 1–2 December 2026
- **Purpose:** Research planning, data preparation, R programming, statistical analysis, interpretation of results, forecasting, and project documentation.

Other software used in the project:
- RStudio for data processing and statistical analysis.
- R packages: `foreign`, `dplyr`, `tidyr`, and `ggplot2`.
- GitHub for publishing the research project.

RStudio, R, and GitHub were used as research and programming tools, not as AI tools.

---

## 2. Exact Prompts Used (Verbatim)

The following list contains the substantive, task-related user prompts from the project conversation. They are reproduced in their original language and wording, without translation or correction.

### A. Data files and research workflow

**Prompt 1**

> Мій WVS-файл називається: ZA7503_EVS_WVS_Merge_Syntax_SPSS.sps. Спосіб роботи: unsure. Що робимо далі?

**Prompt 2**

> Ну не має цього вигляд, я не розумію. Я зайшла просто ще ванзіпнути цей файл. Там просто оця от херня, яку я тобі до цього скинула про цей код. Нема там нічого, щоб закінчувалось на sav. Нема

**Prompt 3**

> Блядь, там є SAVZIP SPSS і ZIP stata. Ну, я не знаю, який ти хочеш, щоб я скачала

**Prompt 4**

> Все, я его скачала. Что дальше робити?

**Prompt 5**

> Так, він є. Я тобі казала, що оцей от SAV в попередньому повідомленні. Це джамові. І оці от трендс, так? Оце от штучка — це, ну я його вже анзіпнула. Він у мене є зіпнутий, а є вже анзіпнутий. От. І він теж SAV, коротше там в кінці

### B. Choosing a simpler technical approach

**Prompt 6**

> Блин, а вся фигните по некто можна зробити, бо воно в мене дуже довго завантажується. Я вже зараз третій раз буду пробувати. Типу не можна, я не знаю, якось попроще зробити?

**Prompt 7**

> У мене ліміт по сраним файлам. Давай, пожалуйста, просто мені скажи. Я думала це набагато простіше, я думала можна якусь херню просто проаналізувати, блядь, оця магідка чи в Клоді чи в цій херні. А воно виявляється так довго. Це піздець. Коротше, ладно, психологічну допомогу відставити. Просто от мені, короче, я тобі не скину ці файли

**Prompt 8**

> Ні, в мене немає цієї залупи. Давай дальше, коротше, робити, що там треба.

**Prompt 9**

> Короче, а я просто я нічого не розумію в цьому всьому, от, але я хіба не можу, типу, на GitHub, я не знаю, якось типу закинути ці файли, сказати, блядь, виберіть там цю німецьку срану йобану, блядь, проаналізуй мені релігію. Ні, ну просто я вже чесно, типу, ну я не знаю, я вже пробувала цю всю херню завантажувати. Воно просто, ну типу може ми можемо якось до іншого способу перейти? Просто я не вірю, що це настільки багато часу займає і настільки багато всього треба робити

### C. RStudio and technical assistance

**Prompt 10**

> Ну, я не знаю, типу я оце скопіювала, вставила, натиснула Enter, але в мене типу, ну, я не знаю, в мене немає такого, що там щось завантажується, типу чи щось такого. Я просто нажала Enter і все.

**Prompt 11**

> Okay, yeah блядь, давай попробуем дальше. Ну я оцю херню зробила. Що далі робити?

**Prompt 12**

> Дивись, в мене типу я це все, я зробила Ctrl плюс S. У верхній частині вкладці я знайшла source. Там, короче, source on save і типу галочку можна поставити. Ну я натисла галочку, от, а далі я не розумію. Перше вікно вибору файлу, от типу можна щось детальніше?

### D. Forecast interpretation and documentation

**Prompt 13**

> Короче, слухай, а чисто в теории можно с этого текста типа з моїх оцих от промптів, ну мати повинна, якщо можна. Тому що тіпа це буде нормально рахуватися чи краще так не робити?

**Prompt 14**

> Тобто краще я просто хотіла мати забрати зі своїх промптів. Ну типу там тільки один є, але тим не менш все-таки воно якось не дуже гарно просто виглядає. То думаєш, що краще не забирати? А якщо я заберу в теорії, ну типу

**Prompt 15**

> давай заново про аі лог

**Prompt 16**

> Ну це добре, але мені от в форкасті мені потрібні типу reasons, да, чому саме так буде? От ти можеш мені навести якісь приклади з нашого дослідження, чому саме так це якби буде відбуватись

**Prompt 17**

> Окей, я це все зробила, але мені потрібно ще AI use log with four elements: tool, tier date, exact prompts verbatim і, короче, да, мені потрібно прям весь лог

---

## 3. How AI Output Was Used and Why

ChatGPT was used as an interactive research assistant. Its suggestions were not accepted automatically: code was copied into RStudio, executed, and checked against the resulting outputs.

### 3.1. Data preparation

ChatGPT explained the difference between the EVS and WVS data files and the SPSS syntax file.

When Jamovi could not open the large WVS file and the initial R import attempt using `haven` failed, ChatGPT suggested using the R package `foreign`.

This alternative worked. The resulting dimensions were:

- EVS: 224,434 respondents and 635 variables.
- WVS: 442,473 respondents and 732 variables.

These dimensions were checked against the official dataset documentation.

### 3.2. Country selection and data processing

ChatGPT provided R code to identify Germany using country code 276 and to filter the EVS and WVS datasets separately.

The resulting German samples were:

- EVS: 11,023 respondents.
- WVS: 7,664 respondents.

The data were then combined at the analytical level using selected variables rather than by executing the complete official SPSS merge syntax.

The resulting analytical dataset contained 18,636 respondents after applying the age and weight filters.

### 3.3. Operationalisation of religiosity

ChatGPT assisted with selecting and operationalising three dimensions:

- **Believing:** F050, belief in God.
- **Belonging:** F025, religious denomination.
- **Practice:** F028, frequency of attending religious services.

An initial suggestion to use F024 for religious belonging was checked against the actual data. The German WVS sample contained only missing values for F024. Therefore, F025 was used instead.

The code treated F025 = 0 as no religious affiliation and F025 = 1–9 as belonging to a denomination. However, the differences in how religious non-affiliation was recorded in EVS and WVS were retained as a methodological limitation.

For F028, responses 1–3 were classified as attendance at least monthly, while responses 4–8 were classified as less frequent attendance or never.

### 3.4. Descriptive statistics and visualisation

ChatGPT generated R code for:

- Weighted percentages using S017.
- Grouping respondents into birth cohorts based on year of birth.
- Calculating results by survey year and birth cohort.
- Creating charts of believing, belonging, and practice.

The researcher ran the code and inspected the resulting tables and graphs.

The WVS 2006 German sample contained 2,064 missing responses for F050. These were treated as missing values rather than as respondents who did not believe in God.

### 3.5. Back-casting and forecasting

ChatGPT suggested a linear regression model using survey year and data source (EVS or WVS).

The initial weighted regression approach produced extremely wide and implausible prediction intervals. These results were not used.

The model was revised to use unweighted ordinary least squares regression on the annual weighted percentages. The researcher then used the revised model to:

1. Train the model on observations up to 2013.
2. Predict the 2017 EVS and 2018 WVS results.
3. Compare predicted and actual values.
4. Calculate MAE and RMSE.
5. Forecast the three dimensions of religiosity to 2036.
6. Calculate approximate 80% and 95% prediction ranges.

The resulting point forecasts were:

| Dimension | 2036 estimate |
|---|---:|
| Believing | 55.7% |
| Belonging | 57.6% |
| Practice | 11.8% |

These values were used as exploratory projections, not certain predictions.

### 3.6. Research interpretation and documentation

ChatGPT assisted with interpreting the historical trends and explaining possible reasons for the forecast, including generational differences and the decline in regular attendance at religious services.

It also assisted in drafting:
- `README.md`
- `AI_USE_LOG.md`
- `MY_FORECAST.md`

The researcher reviewed the proposed text and retained methodological limitations and uncertainty in the final interpretation.

---

## 4. Verification of Claims Against Named Sources

Several claims suggested or discussed with ChatGPT were checked against official documentation.

### Source 1: World Values Survey Association

**World Values Survey Association. (2024). WVS/EVS Trend 1981–2022.**

https://www.worldvaluessurvey.org/WVSEVStrend.jsp

This source was used to verify that:

- The EVS and WVS trend files are distributed separately.
- The EVS Trend File is version 3.0.0.
- The WVS Trend File is version 4.1.0.
- The official Integrated Values Surveys dataset is constructed by merging the two trend files using the provided merge syntax.

This verification was important because the project used selected variables from the two files rather than the complete official integrated dataset.

### Source 2: GESIS Variable Report

**European Values Study / GESIS. (2022). EVS Trend File 1981–2017 Variable Report. GESIS-Variable Reports 12/2022, Section 6.2: Religious denomination.**

https://access.gesis.org/dbk/71051

This source was used to check the harmonised F025 religious-denomination variable and its relationship to the EVS survey waves.

### Source 3: GESIS Joint EVS/WVS Documentation

**GESIS. Joint EVS/WVS 2017–2022 Dataset, Variable F025: Religious denomination.**

https://access.gesis.org/dbk/69548

This documentation explains an important comparability limitation: EVS explicitly asked respondents whether they belonged to a religious denomination, whereas WVS asked for the respondent's denomination and recorded "do not belong" only when respondents mentioned this spontaneously.

This was used to justify treating the belonging results with caution.

### Source 4: GESIS Joint EVS/WVS Documentation, Variables F028 and F050

**GESIS. Joint EVS/WVS 2017–2022 Dataset.**

F028 — How often do you attend religious services:  
https://access.gesis.org/dbk/69548

F050 — Believe in God:  
https://access.gesis.org/dbk/69548

These entries were checked to verify the meaning of the survey questions and the response categories used in the operationalisation.

---

## 5. Limitations and Researcher Responsibility

The researcher retained responsibility for the final analytical decisions and interpretation.

The project has several limitations:

1. The full official IVS dataset was not created by executing the official SPSS merge syntax. Selected variables were processed separately and combined for the analysis.
2. The F025 measure is not fully comparable between EVS and WVS.
3. F050 responses were completely missing for German WVS respondents in 2006.
4. EVS and WVS are repeated cross-sectional surveys rather than panel studies.
5. The youngest birth cohort contains relatively few observations.
6. The selected files did not provide a usable common regional variable for a consistent East–West Germany comparison.
7. The R `foreign` import produced warnings about some SPSS record types, although the script completed and returned the expected dataset dimensions.
8. The linear forecast extrapolates historical trends and cannot account for all future social, political, demographic, and cultural changes.

The final results were reviewed against the actual R outputs and the available official documentation. AI-generated suggestions were treated as assistance rather than as independently verified research findings.
