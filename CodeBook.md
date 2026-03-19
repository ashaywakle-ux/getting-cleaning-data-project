# CodeBook — UCI HAR Tidy Dataset

## Source Data
- 30 volunteers performed 6 activities wearing a Samsung Galaxy S II
- Sensors: 3-axial accelerometer + gyroscope at 50 Hz
- Download: https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip

## Transformations
1. Merged training and test sets into one dataset (10,299 rows x 563 columns)
2. Extracted only mean() and std() columns (66 feature columns retained)
3. Replaced numeric activity IDs with descriptive names (e.g. WALKING, LAYING)
4. Expanded abbreviated variable names (e.g. Acc -> Accelerometer, Gyro -> Gyroscope)
5. Created tidy summary: average of each variable per subject per activity (180 rows x 68 columns)

## Identifier Variables
- subject: integer, 1-30, ID of the volunteer
- activity: character, WALKING / WALKING_UPSTAIRS / WALKING_DOWNSTAIRS / SITTING / STANDING / LAYING

## Feature Variables (66 columns, all prefixed with Avg_)
- All values are averages over each subject-activity pair
- Accelerometer signals: units of g (gravity), normalized to [-1, 1]
- Gyroscope signals: units of radians/second, normalized to [-1, 1]
- Time domain signals prefixed with Time
- Frequency domain signals (FFT) prefixed with Frequency
- Mean values indicated by _Mean_, standard deviation by _StdDev_
- Axis direction indicated by _X, _Y, _Z suffix where applicable
