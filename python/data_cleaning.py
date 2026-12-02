
import pandas as pd

df = pd.read_csv("dataset/raw/bank_loan_synthetic_1500.csv")

print("Original records:", len(df))

# Remove duplicate records
df = df.drop_duplicates()

# Each loan should have a unique ID
df = df.drop_duplicates(subset="loan_id")

# Convert date columns
df["application_date"] = pd.to_datetime(
    df["application_date"], errors="coerce"
)

df["disbursement_date"] = pd.to_datetime(
    df["disbursement_date"], errors="coerce"
)

# Convert numeric columns
numeric_columns = [
    "loan_amount_inr",
    "funded_amount_inr",
    "amount_received_inr",
    "total_expected_payment_inr",
    "interest_rate_pct",
    "monthly_installment_inr",
    "annual_income_inr",
    "employment_years",
    "loan_term_months",
    "debt_to_income_pct",
    "credit_score"
]

for column in numeric_columns:
    df[column] = pd.to_numeric(df[column], errors="coerce")

# Check missing values before handling them
print("\nMissing values:")
print(df.isnull().sum())

# Fill missing numeric values with the median
for column in numeric_columns:
    df[column] = df[column].fillna(df[column].median())

# Remove records with missing important information
df = df.dropna(
    subset=[
        "loan_id",
        "application_date",
        "disbursement_date",
        "loan_status"
    ]
)

# Remove invalid loan amounts
df = df[
    (df["loan_amount_inr"] > 0) &
    (df["funded_amount_inr"] > 0) &
    (df["funded_amount_inr"] <= df["loan_amount_inr"])
]

# Remove invalid interest rates
df = df[
    (df["interest_rate_pct"] > 0) &
    (df["interest_rate_pct"] <= 100)
]

# Check date consistency
df = df[
    df["disbursement_date"] >= df["application_date"]
]

# Save the cleaned data
df.to_csv(
    "dataset/cleaned/bank_loan_cleaned.csv",
    index=False
)

print("\nCleaned records:", len(df))
print("Cleaning completed.")
