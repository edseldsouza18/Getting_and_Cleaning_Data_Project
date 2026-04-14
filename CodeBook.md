# Code Book for Tidy Dataset

## Overview
This code book describes the variables in the `tidydata.txt` file produced by `run_analysis.R`.

## Data Source
Original data: Human Activity Recognition Using Smartphones Dataset
Version: 1.0

## Transformations Applied
1. Training and test datasets were merged
2. Only mean() and std() measurements were extracted
3. Activity codes were replaced with descriptive names
4. Variable names were made more readable
5. Averages were calculated for each subject-activity combination

## Variables

### Identifier Variables
1. **subject**: Participant ID (1 to 30)
2. **activity**: Activity performed (6 levels):
   - WALKING
   - WALKING_UPSTAIRS
   - WALKING_DOWNSTAIRS
   - SITTING
   - STANDING
   - LAYING

### Measurement Variables (66 total)
All measurement variables are normalized and bounded within [-1,1]. Each represents the **average** of that measurement for the given subject-activity pair.

#### Naming Convention
- **Time**: Time domain signals
- **Frequency**: Frequency domain signals
- **Body**: Body acceleration
- **Gravity**: Gravity acceleration
- **Accelerometer**: Accelerometer measurements
- **Gyroscope**: Gyroscope measurements
- **Jerk**: Jerk signals
- **Magnitude**: Magnitude of signals
- **Mean**: Mean value
- **Std**: Standard deviation
- **X, Y, Z**: 3-axial directions

#### Complete Variable List
1. TimeBodyAccelerometerMeanX
2. TimeBodyAccelerometerMeanY
3. TimeBodyAccelerometerMeanZ
4. TimeBodyAccelerometerStdX
5. TimeBodyAccelerometerStdY
6. TimeBodyAccelerometerStdZ
7. TimeGravityAccelerometerMeanX
8. TimeGravityAccelerometerMeanY
9. TimeGravityAccelerometerMeanZ
10. TimeGravityAccelerometerStdX
... (56 more variables) ...
67. FrequencyBodyGyroscopeJerkMagnitudeMean
68. FrequencyBodyGyroscopeJerkMagnitudeStd

## Dataset Structure
- Dimensions: 180 rows × 68 columns
- File format: Space-separated text file
- Missing values: None
