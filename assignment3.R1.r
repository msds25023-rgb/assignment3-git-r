# Assignment 3: Git & R
# Asmara Tanveer - MSDA25023
# CS 591 Tools & Techniques for Data Science

# Clear workspace
rm(list = ls())

# Set working directory to current folder
setwd("C:/Users/DELL/Desktop/assignment3.R")

# Load required packages
if (!require(data.table)) {
  install.packages("data.table")
  library(data.table)
}

if (!require(ggplot2)) {
  install.packages("ggplot2")
  library(ggplot2)
}

cat("=== ASSIGNMENT 3 STARTING ===\n")
cat("Working directory:", getwd(), "\n")

# Check what files are in the folder
cat("Files in current folder:\n")
files <- list.files(pattern = "\\.csv$")
print(files)

# Load all CSV files
cat("\nLoading data files...\n")

films <- fread("film.csv")
customers <- fread("customer.csv")
payments <- fread("payment.csv")
staff <- fread("staff.csv")
rentals <- fread("rental.csv")
stores <- fread("store.csv")
languages <- fread("language.csv")
inventory <- fread("inventory.csv")
categories <- fread("category.csv")

cat("All files loaded successfully!\n")
cat("Films:", nrow(films), "| Customers:", nrow(customers),
    "| Payments:", nrow(payments), "\n")

# QUESTION 1: PG films with rental duration > 5
cat("\nQUESTION 1: PG films with rental duration > 5 days\n")
q1 <- films[rating == "PG" & rental_duration > 5,
            .(ID = film_id, Title = title, Rating = rating,
              Duration = rental_duration)]
print(q1)
cat("Total:", nrow(q1), "films\n")

# QUESTION 2: Average rental rate by rating
cat("\nQUESTION 2: Average rental rate by rating\n")
q2 <- films[, .(Average_Rate = round(mean(rental_rate), 2)),
            by = .(Rating = rating)]
print(q2)

# QUESTION 3: Films count by language
cat("\nQUESTION 3: Films count by language\n")
q3 <- films[, .(Film_Count = .N), by = .(Language_ID = language_id)]
print(q3)

# QUESTION 4: Customers and their stores
cat("\nQUESTION 4: Customer names and their stores\n")
q4 <- customers[, .(Customer_ID = customer_id, First_Name = first_name,
                    Last_Name = last_name, Store_ID = store_id)]
print(head(q4, 8))

# QUESTION 5: Payments with staff info
cat("\nQUESTION 5: Payment details with staff information\n")
q5 <- payments[staff, on = .(staff_id),
               .(Payment_ID = payment_id, Amount = amount,
                 Date = payment_date, Staff_Name = paste(i.first_name,
                 i.last_name))]
print(head(q5, 8))

# QUESTION 6: Films not rented
cat("\nQUESTION 6: Films that were never rented\n")
rented_films <- unique(inventory[rentals, on = .(inventory_id)]$film_id)
not_rented <- films[!film_id %in% rented_films,
                    .(Film_ID = film_id, Title = title)]
print(not_rented)
cat("Total never rented:", nrow(not_rented), "films\n")

# QUESTION 7: Plot
cat("\nQUESTION 7: Creating graph...\n")
film_ratings <- films[, .(Count = .N), by = .(Rating = rating)]

ggplot(film_ratings, aes(x = Rating, y = Count, fill = Rating)) +
  geom_bar(stat = "identity") +
  labs(title = "Number of Films by Rating Category",
       x = "Film Rating",
       y = "Number of Films") +
  theme_minimal()

cat("Graph created! Check the plot window.\n")
cat("\n=== ASSIGNMENT 3 COMPLETED ===\n")