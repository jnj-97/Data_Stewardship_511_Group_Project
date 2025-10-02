
library(dplyr)

# 1. Load features and activity labels
features <- read.table("UCI_HAR _Dataset/features.txt", col.names = c("index", "feature"))
activities <- read.table("UCI_HAR _Dataset/activity_labels.txt", col.names = c("code", "activity"))

# 2. Load training data
x_train <- read.table("UCI_HAR _Dataset/train/X_train.txt", col.names = features$feature)
y_train <- read.table("UCI_HAR _Dataset/train/y_train.txt", col.names = "code")
subject_train <- read.table("UCI_HAR _Dataset/train/subject_train.txt", col.names = "subject")

# 3. Load test data
x_test <- read.table("UCI_HAR _Dataset/test/X_test.txt", col.names = features$feature)
y_test <- read.table("UCI_HAR _Dataset/test/y_test.txt", col.names = "code")
subject_test <- read.table("UCI_HAR _Dataset/test/subject_test.txt", col.names = "subject")

# 4. Merge training and test datasets
X <- rbind(x_train, x_test)
Y <- rbind(y_train, y_test)
Subject <- rbind(subject_train, subject_test)
merged_data <- cbind(Subject, Y, X)

# 5. Extract only mean and standard deviation measurements
tidy_data <- merged_data %>% select(subject, code, contains("mean"), contains("std"))

# 6. Replace activity codes with descriptive names
tidy_data$code <- activities[tidy_data$code, 2]

# 7. Label dataset with descriptive variable names
names(tidy_data)[2] <- "activity"
names(tidy_data) <- gsub("Acc", "Accelerometer", names(tidy_data))
names(tidy_data) <- gsub("Gyro", "Gyroscope", names(tidy_data))
names(tidy_data) <- gsub("BodyBody", "Body", names(tidy_data))
names(tidy_data) <- gsub("Mag", "Magnitude", names(tidy_data))
names(tidy_data) <- gsub("^t", "Time", names(tidy_data))
names(tidy_data) <- gsub("^f", "Frequency", names(tidy_data))
names(tidy_data) <- gsub("tBody", "TimeBody", names(tidy_data))
names(tidy_data) <- gsub("-mean\\(\\)", "Mean", names(tidy_data), ignore.case = TRUE)
names(tidy_data) <- gsub("-std\\(\\)", "STD", names(tidy_data), ignore.case = TRUE)
names(tidy_data) <- gsub("-freq\\(\\)", "Frequency", names(tidy_data), ignore.case = TRUE)
names(tidy_data) <- gsub("angle", "Angle", names(tidy_data))
names(tidy_data) <- gsub("gravity", "Gravity", names(tidy_data))

# 8. Create a second tidy dataset with the average of each variable
final_data <- tidy_data %>% group_by(subject, activity) %>%summarise_all(mean)

# 9. Save tidy dataset
write.table(final_data, "FinalData.txt", row.name = FALSE)


