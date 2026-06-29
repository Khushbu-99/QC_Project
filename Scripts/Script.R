
#Install Required Packages
install.packages("tidyverse")
install.packages("ggplot2")
install.packages("readr")

library(readr)
library(ggplot2)
library(dplyr)


#Import Data
data  <- read.csv("QC_Project/Data/assay_results.csv")


#View data
head(data)

#Data Quality Checks

#Check missing values
    sum(is.na(data))

#Check structure
  str(data)

#Summary statistics
  summary(data)


#Calculate QC Statistics
mean_assay <- mean(data$Assay)
mean_assay

sd_assay <- sd(data$Assay)
sd_assay

rsd <- (sd_assay/mean_assay)*100
rsd


#Specification Check

#Suppose specification limits are
#Lower Limit = 95%
#Upper Limit = 105%

data <- data %>%
  mutate(Status = ifelse(
    Assay >= 95 & Assay <= 105,
    "Pass",
    "Fail"
  ))

data
table(data$Status)


#Detect Outliers
#Using IQR method:
Q1 <- quantile(data$Assay,0.25)

Q3 <- quantile(data$Assay,0.75)

IQR_value <- IQR(data$Assay)

lower <- Q1 - 1.5*IQR_value

upper <- Q3 + 1.5*IQR_value

outliers <- data %>%
  filter(Assay < lower | Assay > upper)

outliers



#Histogram
ggplot(data,aes(x=Assay)) +
  geom_histogram(
    bins=10,
    fill="skyblue",
    color="black"
  ) +
  theme_minimal()


#Box Plot
ggplot(data,aes(y=Assay)) +
  geom_boxplot(fill="lightgreen") +
  theme_minimal()


#Control Chart
mean_assay <- mean(data$Assay)

sd_assay <- sd(data$Assay)

ucl <- mean_assay + 3*sd_assay

lcl <- mean_assay - 3*sd_assay

ggplot(data,
       aes(x=Sample_ID,
           y=Assay,
           group=1)) +
  geom_line() +
  geom_point(size=3) +
  geom_hline(yintercept=mean_assay,
             color="blue") +
  geom_hline(yintercept=ucl,
             color="red",
             linetype="dashed") +
  geom_hline(yintercept=lcl,
             color="red",
             linetype="dashed") +
  theme_minimal()



#Generate QC Summary Report

report <- data.frame(
  Mean = mean_assay,
  SD = sd_assay,
  RSD = rsd,
  UCL = ucl,
  LCL = lcl
)

report

write.csv(report,
          "QC_Project/Output/QC_Report.csv",
          row.names = FALSE)
list.files("Output")








