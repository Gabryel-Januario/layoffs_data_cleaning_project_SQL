# 🚀 Layoffs Data Cleaning Project

This project focuses on cleaning and preparing a fictional dataset about mass layoffs in tech companies around the world. The dataset was sourced from [Kaggle - Layoffs 2022](https://www.kaggle.com/datasets/swaptr/layoffs-2022), and the goal is to make the data ready for future analysis and insight generation.

---

## 🛠️ Technologies Used

- SQL (MySQL-compatible)
- Window functions (ROW_NUMBER) for duplicate handling
- Data cleaning, normalization, and transformation techniques

---

## 🧹 Cleaning Process Overview

### 1. Create a Staging Table
- A direct copy of the original table was created to preserve raw data for reference or recovery.

### 2. Remove Duplicates
- Identified using `ROW_NUMBER() OVER (...)`.
- Deleted rows with duplicate values across all key columns.

### 3. Standardize the Data
- Normalized inconsistent values (e.g., "Crypto Currency" → "Crypto").
- Fixed country names (e.g., "United States." → "United States").
- Converted `date` values to the correct SQL `DATE` format.

### 4. Handle Null Values
- Filled null industries using other rows from the same company.
- Removed rows with no meaningful data for analysis.

---

## 📂 Project Files

- `layoffs_data_cleaning_project.sql`: Complete SQL script containing all cleaning steps.
- `README.md`: Documentation of the entire project.

---

## ✍️ Author

**Gabryel Vitor Silva Januario**  
Software Engineering Student | Passionate about Data and AI  
🔗 [LinkedIn](https://www.linkedin.com/in/gabryel-januario/)
