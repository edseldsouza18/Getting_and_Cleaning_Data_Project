# ============================================================
# run_analysis.R
# Getting and Cleaning Data - Course Project
# ============================================================

# Set dataset folder
data_dir <- "UCI HAR Dataset"

# ------------------------------------------------------------
# Step 1: Read files
# ------------------------------------------------------------

features <- read.table(file.path(data_dir, "features.txt"), stringsAsFactors = FALSE)
activity_labels <- read.table(file.path(data_dir, "activity_labels.txt"), stringsAsFactors = FALSE)

x_train <- read.table(file.path(data_dir, "train", "X_train.txt"))
y_train <- read.table(file.path(data_dir, "train", "y_train.txt"), col.names = "activity")
subject_train <- read.table(file.path(data_dir, "train", "subject_train.txt"), col.names = "subject")

x_test <- read.table(file.path(data_dir, "test", "X_test.txt"))
y_test <- read.table(file.path(data_dir, "test", "y_test.txt"), col.names = "activity")
subject_test <- read.table(file.path(data_dir, "test", "subject_test.txt"), col.names = "subject")

# ------------------------------------------------------------
# Step 2: Assign feature names
# ------------------------------------------------------------

feature_names <- features[[2]]
colnames(x_train) <- feature_names
colnames(x_test) <- feature_names

# ------------------------------------------------------------
# Step 3: Merge training and test data
# ------------------------------------------------------------

train_data <- cbind(subject_train, y_train, x_train)
test_data <- cbind(subject_test, y_test, x_test)
all_data <- rbind(train_data, test_data)

# ------------------------------------------------------------
# Step 4: Extract only mean() and std() columns
# ------------------------------------------------------------

selected_names <- feature_names[
  grepl("mean()", feature_names, fixed = TRUE) |
    grepl("std()", feature_names, fixed = TRUE)
]

data_subset <- all_data[, c("subject", "activity", selected_names)]

# ------------------------------------------------------------
# Step 5: Replace activity numbers with names
# ------------------------------------------------------------

data_subset$activity <- factor(
  data_subset$activity,
  levels = activity_labels[[1]],
  labels = activity_labels[[2]]
)

# ------------------------------------------------------------
# Step 6: Clean variable names
# ------------------------------------------------------------

clean_names <- names(data_subset)
clean_names <- gsub("[-()]", "", clean_names)
clean_names <- gsub("^t", "Time", clean_names)
clean_names <- gsub("^f", "Frequency", clean_names)
clean_names <- gsub("Acc", "Accelerometer", clean_names)
clean_names <- gsub("Gyro", "Gyroscope", clean_names)
clean_names <- gsub("Mag", "Magnitude", clean_names)
clean_names <- gsub("BodyBody", "Body", clean_names)
clean_names <- gsub("mean", "Mean", clean_names)
clean_names <- gsub("std", "Std", clean_names)

names(data_subset) <- clean_names

# ------------------------------------------------------------
# Step 7: Create second tidy dataset with averages
# ------------------------------------------------------------

measure_cols <- setdiff(names(data_subset), c("subject", "activity"))

formula_text <- paste(
  "cbind(",
  paste(measure_cols, collapse = ", "),
  ") ~ subject + activity",
  sep = ""
)

tidy_data <- aggregate(as.formula(formula_text), data = data_subset, FUN = mean)

tidy_data <- tidy_data[order(tidy_data$subject, tidy_data$activity), ]
rownames(tidy_data) <- NULL

# ------------------------------------------------------------
# Step 8: Write output
# ------------------------------------------------------------

write.table(tidy_data, "tidydata.txt", row.names = FALSE, quote = FALSE)

cat("tidydata.txt created successfully.\n")
cat("Rows   :", nrow(tidy_data), "\n")
cat("Columns:", ncol(tidy_data), "\n")

