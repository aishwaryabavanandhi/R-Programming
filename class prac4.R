# STEP 1: Read the dataset
data <- read.csv("C:/Users/B Aishwarya/Downloads/sleep_deprivation_dataset_detailed.csv", stringsAsFactors = FALSE)

# STEP 2: Show column names (for verification)
print(colnames(data))

# STEP 3: Automatically detect and fix Age column
age_col <- grep("^age$|^Age$|^AGE$|Age_Group|age_group", colnames(data), value = TRUE)

if (length(age_col) == 0) {
  stop("Age column not found in the dataset")
} else {
  data$Age <- data[[age_col[1]]]
}

# STEP 4: Automatically detect Sleep Hours column
sleep_col <- grep("sleep", colnames(data), ignore.case = TRUE, value = TRUE)
data$Sleep_Hours <- data[[sleep_col[1]]]

# STEP 5: Automatically detect Gender column
gender_col <- grep("gender|sex", colnames(data), ignore.case = TRUE, value = TRUE)
data$Gender <- data[[gender_col[1]]]

# STEP 6: Add Height and Weight
set.seed(123)

data$Height_cm <- sample(150:180, nrow(data), replace = TRUE)
data$Weight_kg <- sample(45:80, nrow(data), replace = TRUE)

# STEP 7: Create final dataframe
health_df <- data.frame(
  Age = data$Age,
  Sleep_Hours = data$Sleep_Hours,
  Gender = data$Gender,
  Height_cm = data$Height_cm,
  Weight_kg = data$Weight_kg
)

# STEP 8: Display dataframe
print(health_df)

# STEP 9: Summary (optional)
summary(health_df)


# STEP 1: Read dataset
data <- read.csv("C:/Users/B Aishwarya/Downloads/sleep_deprivation_dataset_detailed.csv", stringsAsFactors = FALSE)

# STEP 2: Show column names
print(colnames(data))

# STEP 3: Detect Name column safely
name_col <- grep("name", colnames(data), ignore.case = TRUE, value = TRUE)

if (length(name_col) == 0) {
  # If no name column, create a dummy Name column
  x <- paste("Person", 1:nrow(data))
} else {
  x <- data[[name_col[1]]]
}

# STEP 4: Create other objects
y <- data$Age
z <- data$Sleep_Hours

# STEP 5: Check lengths (important)
length(x)
length(y)
length(z)

# STEP 6: Create dataframe
final_df <- data.frame(
  Name = x,
  Age = y,
  Sleep_Hours = z
)

# STEP 7: Display output
print(final_df)

# STEP 8: Summary
summary(final_df)


# STEP 1: Read dataset
data <- read.csv("C:/Users/B Aishwarya/Downloads/sleep_deprivation_dataset_detailed.csv", stringsAsFactors = FALSE)

# STEP 2: Create Name vector (x)
name_col <- grep("name", colnames(data), ignore.case = TRUE, value = TRUE)

if (length(name_col) == 0) {
  x <- paste("Person", 1:nrow(data))
} else {
  x <- data[[name_col[1]]]
}

# STEP 3: Create Age and Sleep Hours vectors
y <- data$Age
z <- data$Sleep_Hours

# STEP 4: Add Height and Weight (if not present)
set.seed(123)

h <- if ("Height_cm" %in% colnames(data)) {
  data$Height_cm
} else {
  sample(150:180, nrow(data), replace = TRUE)
}

w <- if ("Weight_kg" %in% colnames(data)) {
  data$Weight_kg
} else {
  sample(45:80, nrow(data), replace = TRUE)
}

# STEP 5: Combine all as rows in table format
final_table <- as.data.frame(rbind(
  x = x,
  y = y,
  z = z,
  h = h,
  w = w
))

# STEP 6: Print table
print(final_table)
