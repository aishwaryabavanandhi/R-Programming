data <- read.csv("C:/Users/B Aishwarya/Downloads/Virat-Kohli-International-Cricket-Centuries.csv")

data <- read.csv("C:/Users/B Aishwarya/Downloads/Virat-Kohli-International-Cricket-Centuries.csv")
venue_table <- table(data$Venue)
common_venue_table <- venue_table[venue_table > 1]
stadium_vector <- names(common_venue_table)
count_vector <- as.vector(common_venue_table)
venue_ground_map <- unique(data[c("Venue", "Ground")])
venue_common_vector <- venue_ground_map$Ground[match(stadium_vector, venue_ground_map$Venue)]
length(stadium_vector)
stadium_vector
venue_common_vector
count_vector





data <- read.csv("C:/Users/B Aishwarya/Downloads/Virat-Kohli-International-Cricket-Centuries.csv")
print("Before Conversion:")
str(data)

# Convert relevant columns to factor data type
data$Against <- as.factor(data$Against)
data$Position <- as.factor(data$Position)
data$Innings <- as.factor(data$Innings)
data$Venue <- as.factor(data$Venue)
data$Ground <- as.factor(data$Ground)
data$Result <- as.factor(data$Result)

# 3. VERIFY THE CONVERSION
print("After Conversion:")
str(data)

# 4. VIEW FACTOR LEVELS (the unique categories)
print("Levels of 'Against' Factor:")
levels(data$Against)

print("Levels of 'Ground' Factor:")
levels(data$Ground)




# 1. READ THE CSV FILE AND ASSIGN IT TO 'data'
# *** Replace the path with your actual, corrected file path: ***
data <- read.csv("C:/Users/B Aishwarya/Downloads/Virat-Kohli-International-Cricket-Centuries.csv")

# 2. CONVERT 'Result' and 'Venue' to Factor Data Types
# This is usually done automatically, but this ensures it.
data$Result <- as.factor(data$Result)
data$Venue <- as.factor(data$Venue)

# 3. VERIFY DATA TYPES
# Check the structure to confirm they are now 'Factor'
print("Structure of Result and Venue:")
str(data$Result)
str(data$Venue)

# 4. INSPECT FACTOR LEVELS (The unique categories in each column)

# A. Levels of 'Result'
print("Unique Match Results (Factor Levels):")
levels(data$Result)
# Expected Output: [1] "Drawn" "Lost" "Lost (D/L)" "No Result" "Tied" "Won"

# B. Levels of 'Venue' (The list of all stadiums)
print("Unique Stadiums (Factor Levels - first 10):")
head(levels(data$Venue), 10) # Print only the first 10 for brevity

# 5. PERFORM A SIMPLE ANALYSIS (Using the factors in a table)

# Example: Create a frequency table of match results
print("Frequency Table of Match Results:")
table(data$Result)

# Example: Create a frequency table of centuries per venue (which you did before)
print("Frequency Table of Centuries per Venue (first 10):")
head(table(data$Venue), 10)



plot.new(1,3)