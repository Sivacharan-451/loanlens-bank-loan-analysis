
import streamlit as st
import plotly.express as px
import pandas as pd
from database import load_data


# Page configuration
st.set_page_config(
    page_title="Bank Loan Analysis",
    page_icon="🏦",
    layout="wide"
)


# Dashboard title
st.title("🏦 Bank Loan Analysis Dashboard")
st.write("Explore loan applications and funding performance.")


# Load data from MySQL
try:
    df = load_data()

except Exception as error:
    st.error("Unable to load data from MySQL.")
    st.exception(error)
    st.stop()


# Check required columns
required_columns = [
    "loan_id",
    "loan_status",
    "loan_purpose",
    "loan_amount_inr",
    "funded_amount_inr"
]

missing_columns = [
    column for column in required_columns
    if column not in df.columns
]

if missing_columns:
    st.error(f"Missing columns: {missing_columns}")
    st.stop()


# Convert numeric columns
df["loan_amount_inr"] = pd.to_numeric(
    df["loan_amount_inr"], errors="coerce"
)

df["funded_amount_inr"] = pd.to_numeric(
    df["funded_amount_inr"], errors="coerce"
)


# Sidebar filter
st.sidebar.header("Filters")

status_options = sorted(
    df["loan_status"].dropna().unique().tolist()
)

selected_status = st.sidebar.multiselect(
    "Select Loan Status",
    status_options,
    default=status_options
)


# Apply filter
filtered_df = df[
    df["loan_status"].isin(selected_status)
]


# KPI metrics
st.subheader("Loan Summary")

col1, col2, col3 = st.columns(3)

with col1:
    st.metric(
        "Loan Applications",
        f"{len(filtered_df):,}"
    )

with col2:
    total_funded = filtered_df[
        "funded_amount_inr"
    ].sum()

    st.metric(
        "Total Funded Amount",
        f"₹{total_funded:,.0f}"
    )

with col3:
    average_loan = filtered_df[
        "loan_amount_inr"
    ].mean()

    st.metric(
        "Average Loan Amount",
        f"₹{average_loan:,.0f}"
        if not pd.isna(average_loan)
        else "₹0"
    )


# Loan status chart
st.subheader("Loan Applications by Status")

status_counts = (
    filtered_df["loan_status"]
    .value_counts()
    .reset_index()
)

status_counts.columns = [
    "Loan Status",
    "Applications"
]

fig_status = px.pie(
    status_counts,
    names="Loan Status",
    values="Applications",
    hole=0.4,
    title="Loan Status Distribution"
)

st.plotly_chart(
    fig_status,
    use_container_width=True
)


# Loan applications by purpose
st.subheader("Loan Applications by Purpose")

purpose_counts = (
    filtered_df["loan_purpose"]
    .value_counts()
    .reset_index()
)

purpose_counts.columns = [
    "Loan Purpose",
    "Applications"
]

fig_purpose = px.bar(
    purpose_counts,
    x="Loan Purpose",
    y="Applications",
    title="Applications by Loan Purpose",
    text="Applications"
)

fig_purpose.update_layout(
    xaxis_title="Loan Purpose",
    yaxis_title="Number of Applications"
)

st.plotly_chart(
    fig_purpose,
    use_container_width=True
)


# Funded amount by purpose
st.subheader("Funded Amount by Purpose")

funded_by_purpose = (
    filtered_df.groupby("loan_purpose")[
        "funded_amount_inr"
    ]
    .sum()
    .reset_index()
)

fig_funded = px.bar(
    funded_by_purpose,
    x="loan_purpose",
    y="funded_amount_inr",
    title="Total Funded Amount by Loan Purpose",
    labels={
        "loan_purpose": "Loan Purpose",
        "funded_amount_inr": "Funded Amount (₹)"
    }
)

st.plotly_chart(
    fig_funded,
    use_container_width=True
)


# Loan amount distribution
st.subheader("Loan Amount Distribution")

fig_distribution = px.histogram(
    filtered_df,
    x="loan_amount_inr",
    nbins=20,
    title="Distribution of Loan Amounts",
    labels={
        "loan_amount_inr": "Loan Amount (₹)"
    }
)

st.plotly_chart(
    fig_distribution,
    use_container_width=True
)


# Dataset table
st.subheader("Loan Records")

st.dataframe(
    filtered_df,
    use_container_width=True
)
