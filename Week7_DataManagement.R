# Create data frame with missing values
students_na <- data.frame(
  Name = c("Aisha", "Bryan", "Chloe", "Daniel", "Emily"),
  Gender = c("Female", "Male", "Female", "Male", "Female"),
  Age = c(22, NA, 21, 24, 22),
  Test_Score = c(85, 78, NA, 65, 88),
  Attendance = c(90, 85, 95, NA, 88)
)

# Check for missing values
is.na(students_na)

# Count missing values in each column
colSums(is.na(students_na))

# Replace missing Age with mean age
students_na$Age[is.na(students_na$Age)] <-
  mean(students_na$Age, na.rm = TRUE)

# Replace missing Test_Score with median test score
students_na$Test_Score[is.na(students_na$Test_Score)] <-
  median(students_na$Test_Score, na.rm = TRUE)

# Replace missing Attendance with 0
students_na$Attendance[is.na(students_na$Attendance)] <- 0

# View updated data frame
students_na
