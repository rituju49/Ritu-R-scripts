# 1. Set Working Directory
getwd()
# 2. Create Project Folder
dir.create("raw_data")
dir.create("clean_data")
dir.create("script")
dir.create("Result")
dir.create("plot")
# 3. Download "patient_info.csv" dataset from GitHub repository

# load the dataset into your R environment
data <- read.csv("E:/AI_Omics_Internship_2025/patient_info.csv")

# Inspect the structure of the dataset using appropriate R functions
str(data)
summary(data)
# Identify variables with incorrect or inconsistent data types.
library(stringr)
data$gender    <- str_to_title(str_trim(data$gender))
data$diagnosis <- str_to_title(str_trim(data$diagnosis))
data$smoker    <- str_to_title(str_trim(data$smoker))
# View unique values to spot unexpected entries
unique(data$gender)    
unique(data$diagnosis) 
unique(data$smoker) 

# Convert variables to appropriate data types where needed
# Convert categorical columns to factors
data$gender    <- factor(data$gender, levels = c("Male", "Female"))
data$diagnosis <- factor(data$diagnosis) 
# Create binary factor for smoking status: 1 for Yes, 0 for No
data$SmokingBinary <- ifelse(data$smoker == "Yes", 1, 0)
# Make it a factor with clear labels
data$SmokingBinary <- factor(data$SmokingBinary,
                             levels = c(0, 1),
                             labels = c("No", "Yes"))
# Save the cleaned dataset in your clean_data folder 
write.csv(data, "clean_data/patient_info_clean.csv")

