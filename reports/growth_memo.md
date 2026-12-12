
from pathlib import Path

# Experiment results
rate_a = experiment_summary.loc["A", "conversion_rate"] * 100
rate_b = experiment_summary.loc["B", "conversion_rate"] * 100

if p_value < 0.05 and rate_b > rate_a:
    recommendation = (
        "Proceed with a controlled, phased rollout of the simplified "
        "onboarding screen. Monitor conversion and retention after rollout."
    )
elif p_value < 0.05 and rate_b < rate_a:
    recommendation = (
        "Do not roll out Group B. Its conversion rate is significantly "
        "lower than Group A."
    )
else:
    recommendation = (
        "Do not roll out Group B as the default yet. The experiment "
        "does not provide sufficient statistical evidence of improved "
        "conversion. Conduct a larger or longer experiment."
    )

# RFM summary
rfm_text = rfm_counts.to_string(index=False)

# Cohort retention
if 1 in retention_table.columns:
    month_one_retention = retention_table[1].dropna().mean()
    retention_text = f"{month_one_retention:.2f}%"
else:
    retention_text = "Not available"

memo = f"""
# PesaPap Growth Analytics – Growth Memo

## Result

PesaPap recorded {total_users:,} registered users, of whom
{transacting_users:,} completed at least one valid transaction.

The valid transaction conversion rate was
{transaction_conversion_rate:.2f}%.

After signup-date validation, {total_valid_transactions:,}
valid transactions remained from the original 12,000.
A total of 3,737 transactions (31.14%) occurred before
the recorded signup date, affecting 1,749 users.

Total valid transaction value was KES {total_transaction_value:,.2f},
with an average transaction value of KES {average_transaction_value:,.2f}.

### Customer segments

{rfm_text}

Average observed Month 1 cohort retention:
{retention_text}

### Onboarding experiment

- Group A conversion: {rate_a:.2f}%
- Group B conversion: {rate_b:.2f}%
- Relative lift: {relative_lift:.2f}%
- Chi-square statistic: {chi2:.4f}
- P-value: {p_value:.4f}
- 95% confidence interval for the conversion-rate difference:
  {lower * 100:.2f} to {upper * 100:.2f} percentage points.

## Impact

The results provide a baseline for understanding customer acquisition,
transaction activity and customer retention.

The experiment indicates whether simplifying onboarding provides
evidence of improved conversion. The RFM and cohort analyses help
identify opportunities to improve repeat usage and customer engagement.

## Recommendation

{recommendation}

The Growth team should continue monitoring registration conversion,
monthly active users, transaction value and customer retention.

## Caveats

- The analysis excludes transactions occurring before the recorded
  signup date, based on the assumption that these dates are invalid.
- The original transaction records were preserved.
- Transaction value represents money processed, not company revenue
  or profit.
- The experiment measures conversion, not long-term retention.
- Statistical significance does not necessarily establish
  commercial significance.
- Cohort retention is based on observed valid transactions.
- Findings should be interpreted in light of the generated dataset
  and its limitations.
"""

Path("reports/growth_memo.md").write_text(memo, encoding="utf-8")

print(memo)
print("\nGrowth memo saved successfully!")
