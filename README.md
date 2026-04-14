# Getting and Cleaning Data Course Project

## Project Overview
This project demonstrates the ability to collect, work with, and clean a dataset to prepare tidy data that can be used for later analysis.

## Dataset
The data used in this project comes from the "Human Activity Recognition Using Smartphones" dataset. It contains measurements from accelerometers and gyroscopes of 30 volunteers performing 6 activities.

## Files
- `run_analysis.R`: The main R script that performs the analysis
- `tidydata.txt`: The final tidy dataset output
- `CodeBook.md`: Describes the variables, data, and transformations

## How to Run
1. Download the dataset from: https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip
2. Extract the zip file
3. Place `run_analysis.R` in the same directory as the `UCI HAR Dataset` folder
4. Run `source("run_analysis.R")` in R

## What the Script Does
1. Merges the training and test sets
2. Extracts only mean and standard deviation measurements
3. Uses descriptive activity names
4. Labels variables with descriptive names
5. Creates a second tidy dataset with averages for each subject-activity pair

## Output
The script produces `tidydata.txt` with 180 observations (30 subjects × 6 activities) and 68 variables.
