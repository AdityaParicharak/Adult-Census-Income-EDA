# Exploratory Data Analysis: Adult Census Income

This repository contains a detailed Exploratory Data Analysis (EDA) of census data, focusing on the demographic and financial factors associated with different income levels. The project utilizes R to perform data cleaning, K-Nearest Neighbors (KNN) imputation, and structural analysis of education-based income groupings. The final project report can be found in this repository.

## Project Overview
The objective of this study is to explore the relationships between education, gender, and income. By using statistical summaries and decision tree-based partitioning, we identify key "tipping points" in education that correlate with higher income brackets.

## Dataset
The dataset `proj1.csv` consists of 14,797 records. Key variables analyzed include:
* **education:** Years of education or education level index.
* **marital-status:** 7 categories (e.g., Married-civ-spouse, Divorced, Never-married).
* **sex:** Male or Female.
* **capital-gain / capital-loss:** Financial investment data.
* **income:** Income category (`<=50K` or `>50K`).

## Methodology

### 1. Data Cleaning & KNN Imputation
* **Handling Outliers:** Addressed "missing" values in the `capital-gain` column (originally coded as `99999`) by replacing them with `NA` to prevent skewed averages.
* **Statistical Imputation:** Used the `caret` and `RANN` libraries to perform KNN imputation, providing a more representative statistical profile for the financial variables.

### 2. Structural Analysis (Decision Tree Partitioning)
* **Education Splitting:** Rather than for prediction, a decision tree (`rpart`) was used to find the most statistically significant boundaries in the `education` variable.
* **Feature Binning:** Based on these splits, education was grouped into four distinct bins to better visualize income trends:
    * `[-Inf, 9.5]`
    * `(9.5, 12.5]`
    * `(12.5, 13.5]`
    * `(13.5, Inf]`



### 3. Visual Analysis
* **Income Distribution:** Created stacked bar charts using `ggplot2` to compare raw counts across education bins.
* **Normalized Proportions:** Generated normalized charts to show the percentage of high-income individuals within each education category, revealing a clear upward trend as education increases.

## Key Insights
* **Education Tipping Points:** The analysis highlights specific education levels where the proportion of individuals earning `>50K` increases significantly.
* **Gender Disparity:** The EDA revealed that **30.25%** of males in the dataset are in the high-income bracket, compared to **11.48%** of females.
* **Data Integrity:** Replacing placeholder values (`99999`) with imputed data allowed for a more accurate calculation of mean and standard deviation for the population's financial gains.

## Repository Structure
* `DataAndCode`: The file that contains the data set and the code used for EDA.
* `proj1.csv`: The census dataset (inside `DataAndCode`).
* `Paricharak_Aditya_Project1_RScript.R`: R script for cleaning, imputation, and EDA  (inside `DataAndCode`).
* `Project_Report.pdf`: Comprehensive report detailing the findings and statistical tables and demonstrating discussions.

## Requirements
To run the R script, install the following packages:
```r
install.packages(c("caret", "rpart", "rpart.plot", "RANN", "ggplot2", "scales"))
