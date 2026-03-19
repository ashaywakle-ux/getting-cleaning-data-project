library(dplyr)

zip_url  <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
zip_file <- "UCI_HAR_Dataset.zip"
data_dir <- "UCI HAR Dataset"

if (!file.exists(zip_file)) {
  message("Downloading dataset...")
  download.file(zip_url, destfile = zip_file, method = "libcurl")
}

if (!dir.exists(data_dir)) {
  message("Unzipping dataset...")
  unzip(zip_file)
}

features        <- read.table(file.path(data_dir, "features.txt"), col.names = c("index", "feature"))
activity_labels <- read.table(file.path(data_dir, "activity_labels.txt"), col.names = c("activity_id", "activity_name"))

X_train      <- read.table(file.path(data_dir, "train", "X_train.txt"), col.names = features$feature)
y_train      <- read.table(file.path(data_dir, "train", "y_train.txt"), col.names = "activity_id")
subject_train <- read.table(file.path(data_dir, "train", "subject_train.txt"), col.names = "subject")

X_test      <- read.table(file.path(data_dir, "test", "X_test.txt"), col.names = features$feature)
y_test      <- read.table(file.path(data_dir, "test", "y_test.txt"), col.names = "activity_id")
subject_test <- read.table(file.path(data_dir, "test", "subject_test.txt"), col.names = "subject")

train_data <- cbind(subject_train, y_train, X_train)
test_data  <- cbind(subject_test,  y_test,  X_test)
merged     <- rbind(train_data, test_data)

mean_std_cols <- grep("subject|activity_id|\\.mean\\.|\\.std\\.", names(merged))
extracted     <- merged[, mean_std_cols]

extracted <- merge(extracted, activity_labels, by = "activity_id", all.x = TRUE)
extracted$activity_id <- extracted$activity_name
extracted$activity_name <- NULL
names(extracted)[names(extracted) == "activity_id"] <- "activity"

clean_name <- function(x) {
  x <- gsub("^t",       "Time",          x)
  x <- gsub("^f",       "Frequency",     x)
  x <- gsub("Acc",      "Accelerometer", x)
  x <- gsub("Gyro",     "Gyroscope",     x)
  x <- gsub("Mag",      "Magnitude",     x)
  x <- gsub("BodyBody", "Body",          x)
  x <- gsub("\\.mean\\.", "_Mean_",      x)
  x <- gsub("\\.std\\.",  "_StdDev_",    x)
  x <- gsub("\\.$",      "",             x)
  x <- gsub("\\.+",      "_",            x)
  x <- gsub("_+$",       "",             x)
  x
}
names(extracted) <- clean_name(names(extracted))

tidy_summary <- extracted %>%
  group_by(subject, activity) %>%
  summarise_all(mean) %>% rename_at(vars(-subject, -activity), ~ paste0("Avg_", .))

write.table(tidy_summary, file = "tidy_data.txt", row.names = FALSE, quote = FALSE)
message("Done! Output written to tidy_data.txt")
