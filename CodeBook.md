# CodeBook

## Data Overview

## This project uses the **Human Activity Recognition Using Smartphones Dataset (UCI HAR)**.

## Variable Descriptions

The final tidy dataset (`FinalData.txt`) contains the following variables:

- **subject**: Identifier for each participant (integer: 1–30).
- **activity**: Activity performed (categorical: WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING).
- **Measurement Variables**: Averages of sensor signals. Variables were renamed to be descriptive, e.g.:

  - `TimeBodyAccelerometerMeanX` – Mean time-domain body acceleration in X direction.
  - `TimeBodyAccelerometerSTDY` – Standard deviation of body acceleration in Y direction.
  - `FrequencyBodyGyroscopeMeanZ` – Mean frequency-domain gyroscope signal in Z direction.
  - `TimeGravityAccelerometerMagnitudeMean` – Mean gravity acceleration magnitude.
  - (… and so on for all mean/std features from the original 561 features).

All measurement values are **numeric** and normalized, bounded within [-1, 1].

---

## Missing Data Handling

The dataset contained **no missing values**. All data were complete, and no imputation or removal was necessary.

---

## Data Processing

Steps taken in `GroupWork.R`:

1. Merged training and test datasets.
2. Extracted measurements on the mean and standard deviation only.
3. Replaced numeric activity codes with descriptive names.
4. Cleaned and labeled dataset with descriptive variable names.
5. Created an independent tidy dataset with averages of each variable for each subject and activity.
6. Saved the tidy dataset as `FinalData.txt`.

---

## Code Instructions

- Ensure the dataset is downloaded and extracted in the working directory.
- Run the R script:

```r
source("GroupWork.R")
```

- Output file `FinalData.txt` will be created in the same directory.

---

## Analysis Description

- The main analysis consists of summarizing the mean of each selected variable for each activity and subject.
- This tidy dataset can be used for further analyses such as classification, clustering, or visualization of activity patterns.
