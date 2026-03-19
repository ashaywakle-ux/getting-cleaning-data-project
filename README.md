# Getting and Cleaning Data — Course Project

## Repository Contents
- run_analysis.R — main R script that downloads, cleans, and summarises the data
- tidy_data.txt — final tidy summary dataset (output of run_analysis.R)
- CodeBook.md — describes all variables, units, and transformations
- README.md — this file

## How to Run
1. Open a terminal and navigate to this folder
2. Launch R and install dplyr if needed: install.packages("dplyr")
3. Run the script: Rscript run_analysis.R
4. Output will be written to tidy_data.txt

## What the Script Does
1. Downloads and unzips the UCI HAR dataset automatically
2. Merges training and test sets into one dataset
3. Extracts only mean and standard deviation measurements (66 columns)
4. Replaces numeric activity codes with descriptive names
5. Expands abbreviated variable names to full English words
6. Creates a tidy summary: average of each variable per subject per activity

## Output
- 180 rows (30 subjects x 6 activities)
- 68 columns (subject, activity, and 66 averaged feature columns)
- Saved as space-delimited tidy_data.txt
