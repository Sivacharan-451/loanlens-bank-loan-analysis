# Business Insights – Bank Loan Analysis

> **Dataset Note:** This project uses a synthetic dataset created for learning and portfolio demonstration. The observations below are not real bank performance or lending recommendations.

## 1. Loan Portfolio Overview

The dataset contains 1,500 loan records. The generated loan-status distribution is:

- Fully Paid: 767 loans
- Current: 496 loans
- Charged Off: 237 loans

This means the dataset contains a mix of completed, ongoing, and charged-off loans.

## 2. Repayment Status

- Fully Paid loans represent loans recorded as repaid in the dataset.
- Current loans are ongoing and should not be classified as either fully repaid or charged off.
- Charged Off loans represent loans classified as charged off in this practice dataset.

For good-loan and bad-loan analysis, use Fully Paid as the good-loan category and Charged Off as the bad-loan category. Keep Current loans separate when interpreting repayment outcomes.

## 3. Loan Purpose Analysis

Use the Loan Applications by Purpose and Funded Amount by Purpose visuals to identify:

- The purpose with the largest number of applications.
- The purpose receiving the highest total funded amount.
- Any difference between application volume and funded amount by purpose.

**Finding from your dashboard:** [Add the top loan purpose and its application count.]

**Finding from your dashboard:** [Add the purpose with the highest funded amount and the amount.]

## 4. Loan Amount Distribution

Use the loan amount distribution chart to identify the most common loan amount ranges.

**Finding from your dashboard:** [Add the most frequent loan amount range.]

This can help describe the typical loan size represented in the dataset.

## 5. Business Recommendations

Based on the dashboard results, consider these general analytical recommendations:

1. Monitor Charged Off loans separately from Current loans.
2. Compare loan application volume with funded amounts by purpose.
3. Review the most common loan amount ranges when describing the portfolio.
4. Use status and purpose filters to investigate patterns within the dataset.
5. Validate any apparent risk pattern with additional data before making real lending decisions.

## 6. Limitations

- The dataset is synthetic and does not represent an actual financial institution.
- The results are suitable for practicing data analysis and dashboard development only.
- Observed relationships do not establish cause and effect.
- Findings should not be used to make real credit, lending, or borrower decisions.