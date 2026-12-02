
import pandas as pd
import matplotlib.pyplot as plt
from pathlib import Path

print("EDA script started")

# Find the project folder
project_folder = Path(__file__).resolve().parent.parent

# Load cleaned dataset
file_path = project_folder / "dataset" / "cleaned" / "bank_loan_cleaned.csv"

df = pd.read_csv(file_path)

print("\nDataset loaded successfully")
print("Number of rows:", df.shape[0])
print("Number of columns:", df.shape[1])

# Show loan status
print("\nLoan status:")
print(df["loan_status"].value_counts())

# Calculate basic information
total_loans = len(df)
total_funded = df["funded_amount_inr"].sum()
average_loan = df["loan_amount_inr"].mean()

print("\nTotal loan applications:", total_loans)
print("Total funded amount:", round(total_funded, 2))
print("Average loan amount:", round(average_loan, 2))

# Create chart folder
chart_folder = project_folder / "reports" / "charts"
chart_folder.mkdir(parents=True, exist_ok=True)

# Plot loan status
loan_status = df["loan_status"].value_counts()

loan_status.plot(kind="bar")

plt.title("Loan Applications by Status")
plt.xlabel("Loan Status")
plt.ylabel("Number of Loans")
plt.xticks(rotation=0)
plt.tight_layout()

# Save chart
chart_path = chart_folder / "loan_status.png"
plt.savefig(chart_path, dpi=300)

print("\nChart saved at:", chart_path)

plt.show()

print("\nEDA completed successfully")


# 2. Loan applications by purpose

loan_purpose = df["loan_purpose"].value_counts()

loan_purpose.plot(kind="bar")

plt.title("Loan Applications by Purpose")
plt.xlabel("Loan Purpose")
plt.ylabel("Number of Applications")
plt.xticks(rotation=45, ha="right")
plt.tight_layout()

plt.savefig(chart_folder / "loan_purpose.png", dpi=300)
plt.show()


# 3. Funded amount by purpose

funded_by_purpose = df.groupby("loan_purpose")[
    "funded_amount_inr"
].sum().sort_values(ascending=False)

funded_by_purpose.plot(kind="bar")

plt.title("Funded Amount by Loan Purpose")
plt.xlabel("Loan Purpose")
plt.ylabel("Funded Amount (INR)")
plt.xticks(rotation=45, ha="right")
plt.tight_layout()

plt.savefig(chart_folder / "funded_amount_by_purpose.png", dpi=300)
plt.show()


# 4. Loan amount distribution

plt.figure(figsize=(8, 5))

plt.hist(df["loan_amount_inr"], bins=30)

plt.title("Loan Amount Distribution")
plt.xlabel("Loan Amount (INR)")
plt.ylabel("Number of Loans")
plt.tight_layout()

plt.savefig(chart_folder / "loan_amount_distribution.png", dpi=300)
plt.show()


# 5. Average interest rate by loan status

interest_by_status = df.groupby("loan_status")[
    "interest_rate_pct"
].mean()

interest_by_status.plot(kind="bar")

plt.title("Average Interest Rate by Loan Status")
plt.xlabel("Loan Status")
plt.ylabel("Average Interest Rate (%)")
plt.xticks(rotation=0)
plt.tight_layout()

plt.savefig(chart_folder / "interest_rate_by_status.png", dpi=300)
plt.show()


# 6. Average DTI by loan status

dti_by_status = df.groupby("loan_status")[
    "debt_to_income_pct"
].mean()

dti_by_status.plot(kind="bar")

plt.title("Average DTI by Loan Status")
plt.xlabel("Loan Status")
plt.ylabel("Average DTI (%)")
plt.xticks(rotation=0)
plt.tight_layout()

plt.savefig(chart_folder / "dti_by_status.png", dpi=300)
plt.show()


# 7. Monthly funding trend

df["disbursement_date"] = pd.to_datetime(
    df["disbursement_date"]
)

df["month"] = df["disbursement_date"].dt.to_period("M").astype(str)

monthly_funding = df.groupby("month")[
    "funded_amount_inr"
].sum()

monthly_funding.plot(kind="line", figsize=(12, 5))

plt.title("Monthly Funding Trend")
plt.xlabel("Month")
plt.ylabel("Funded Amount (INR)")
plt.xticks(rotation=45)
plt.tight_layout()

plt.savefig(chart_folder / "monthly_funding_trend.png", dpi=300)
plt.show()

print("All EDA charts created successfully.")

