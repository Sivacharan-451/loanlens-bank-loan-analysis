
import pandas as pd

df = pd.read_csv("../dataset/raw/bank_loan_synthetic_1500.csv")

# Basic information about the dataset
print("Dataset shape:", df.shape)

print("\nFirst five records:")
print(df.head())

print("\nColumn names:")
print(df.columns.tolist())

print("\nData types:")
print(df.dtypes)

# Check data quality
print("\nMissing values:")
print(df.isnull().sum())

print("\nDuplicate records:", df.duplicated().sum())

# Understand the loan portfolio
print("\nLoan status:")
print(df["loan_status"].value_counts())

print("\nLoan purpose:")
print(df["loan_purpose"].value_counts())

# Summary of important financial columns
print("\nLoan amount summary:")
print(df["loan_amount_inr"].describe())

print("\nAnnual income summary:")
print(df["annual_income_inr"].describe())

print("\nInterest rate summary:")
print(df["interest_rate_pct"].describe())
