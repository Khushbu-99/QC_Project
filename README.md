# Pharmaceutical Quality Control Project using R

## Project Overview

This project demonstrates a pharmaceutical quality control (QC) analysis using R programming. The analysis evaluates assay results for a batch of pharmaceutical tablets and performs statistical quality control to determine whether the batch meets the required specifications.

## Objectives

* Import pharmaceutical assay data
* Perform data quality checks
* Calculate descriptive statistics
* Calculate Relative Standard Deviation (RSD)
* Verify assay results against specifications
* Detect outliers using the Interquartile Range (IQR) method
* Visualize the data using histograms and box plots
* Create a statistical control chart
* Generate a Quality Control summary report

## Software Used

* R
* RStudio

## R Packages

* tidyverse
* dplyr
* ggplot2
* readr

## Project Structure

QC_Project/

├── Data/

│   └── assay_results.csv

├── Scripts/

│   └── Script.R

├── Output/

│   └── QC_Report.csv
│   └── Box Plot
│   └── Histogram
│   └── Control Chart

└── README.md


## Analysis Performed

### 1. Data Import

Imported assay data from a CSV file.

### 2. Data Quality Checks

* Checked for missing values
* Examined the data structure
* Generated summary statistics

### 3. Quality Control Statistics

Calculated:

* Mean
* Standard Deviation (SD)
* Relative Standard Deviation (RSD)

### 4. Specification Check

Compared assay values against the acceptance limits of 95% to 105% and classified each sample as Pass or Fail.

### 5. Outlier Detection

Used the Interquartile Range (IQR) method to identify potential outliers.

### 6. Data Visualization

Generated:

* Histogram
* Box Plot
* Statistical Control Chart

### 7. QC Report

Generated a CSV report containing:

* Mean
* Standard Deviation
* Relative Standard Deviation
* Upper Control Limit (UCL)
* Lower Control Limit (LCL)

## Note

The data used in this project is simulated for learning and demonstration purposes only.

## Author

Khushbu Gupta

