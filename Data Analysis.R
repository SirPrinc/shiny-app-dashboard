## necessary libraries for perfoming our analysis for the dashboard.
library(tidyverse)
library(dplyr)
library(readxl)
library(stringr)

## clearing the working environment for our analysis
rm(list = ls())

## import data set for analysis
data <- read_excel("1-Dataset/Power BI - Final Project.xlsx")

copy_of_dataset <- data

## creating my working dataset

copy_of_dataset <-  data %>% 
  rename(
    salary = "Q3 - Current Yearly Salary (in USD)",
    current_role = "Q1 - Which Title Best Fits your Current Role?",
    programming_language = "Q5 - Favorite Programming Language",
    gender = "Q9 - Male/Female?",
    age = "Q10 - Current Age",
    happy_with_salary = "Q6 - How Happy are you in your Current Position with the following? (Salary)",
    happy_with_work= "Q6 - How Happy are you in your Current Position with the following? (Work/Life Balance)"
  ) %>% 
  separate(current_role, into = c("current_role", "other"),sep = "\\(", fill = "right") %>% 
  separate(salary, into = c("lower_range", "high_range"), sep = "-", fill="right") %>% 
  mutate(
    lower_range = str_replace_all(lower_range, "k", ""),
    lower_range = str_replace_all(lower_range, "\\+", ""),
    high_range = str_replace_all(high_range, "k", "")
  ) %>% 
  mutate(
    average_salary = ifelse(lower_range == "225",225,
                            (as.numeric(lower_range) + as.numeric(high_range))/2)
  ) %>% 
  select(-c(lower_range,high_range,other)) %>% 
  separate(current_role, into = c("current_role", "other"),sep = "\\(", fill = "right") %>%
  separate(programming_language, into = c("programming_language", "other"),sep = ":", fill = "right") %>% 
  select(c(average_salary,current_role,programming_language,gender,age,happy_with_salary,happy_with_work))


## the average salary by current roles
average_salary_by_professional <-  copy_of_dataset %>% 
  group_by(current_role) %>% 
  summarise(average = mean(average_salary))

## favorite programming language by current role
programming_laguage_by_role <-  copy_of_dataset %>% 
  select(c(programming_language,current_role)) %>% 
  group_by(programming_language,current_role) %>% 
  summarise(total = n(), .groups = "drop")


## average salary by gender
average_salary_by_gender <- copy_of_dataset %>% 
  select(c(gender,average_salary)) %>% 
  group_by(gender) %>% 
  summarise(average_by_gender = mean(average_salary))


## total survey takers
number_of_all_survery_takers <- nrow(copy_of_dataset)

## average age of all survey takers
average_age_of_participants <- round(mean(copy_of_dataset$age),1)

## average rate of how happy someone is based on their salary
percent_of_happy_with_salary<- round(mean(copy_of_dataset$happy_with_salary, na.rm = TRUE),1)


## average rate of how happy someone is based on their work life balance

plot_chart <- function() {
  barplot(table(mtcars$cyl),
          main = "Number of Cars by Cylinders",
          xlab = "Cylinders",
          ylab = "Count")
  
}


  
  







