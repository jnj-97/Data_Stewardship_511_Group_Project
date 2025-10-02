# README

## Project Overview

This project processes the **UCI HAR Dataset** to produce a clean and tidy dataset for analysis.
The scripts merge training and test data, extract meaningful variables (mean and standard deviation), and summarize them to create a tidy dataset.

---

## Repository Contents

- **UCI_HAR_Datatset** – Folder of unprocessed test and training data.
- **GroupWork.R** – Main R script for processing the dataset.
- **CodeBook.md** – Documentation of dataset, variables, and processing steps.
- **FinalData.txt** – Output tidy dataset (created by running the script).
- **README.md** – This file, explaining how everything fits together.

---

## Script Workflow (GroupWork.R)

1. Reads feature names and activity labels.
2. Loads and merges training and test datasets.
3. Extracts mean and standard deviation variables.
4. Applies descriptive activity names.
5. Renames variables with descriptive labels.
6. Creates a second tidy dataset with averages of each variable by subject and activity.
7. Writes `FinalData.txt` to disk.

---

## How to Run

1. Download and unzip the **UCI HAR Dataset** into your working directory.
2. Place `GroupWork.R` in the same directory.
3. In R, run:

```r
source("GroupWork.R")
```

4. The output `FinalData.txt` will be generated in your working directory.

---

## Notes

- Requires **R** and the **dplyr** package.
- Dataset reference: Anguita et al. (2012), _Human Activity Recognition Using Smartphones_.
- No missing values exist in the dataset.
