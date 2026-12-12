
# PesaPap Growth Analytics

## Project Summary

This project analyses the growth and performance of PesaPap,
a Kenyan digital-payments startup.

The analysis uses Python, SQL and statistical methods to
evaluate customer acquisition, transaction activity,
customer segmentation, cohort retention and onboarding
experiment performance.

## Database Tables

### Users
- Primary key: user_id
- Contains signup date, county and acquisition channel.

### Transactions
- Primary key: txn_id
- Foreign key: user_id
- Contains transaction date, product and amount.

### Experiment
- Primary key: user_id
- Contains experiment group and conversion outcome.

## Project Files

- generate_data.py: Generates the project datasets.
- sql/queries.sql: SQL validation and business queries.
- pesapap_analysis.ipynb: Main analysis notebook.
- reports/growth_memo.md: Business growth memo.
- requirements.txt: Python dependencies.

## How to Run

1. Clone this repository.
2. Install dependencies:

   pip install -r requirements.txt

3. Generate the datasets:

   python generate_data.py

4. Open pesapap_analysis.ipynb in Google Colab or Jupyter.
5. Run all cells from beginning to end.

## Headline Recommendation

See reports/growth_memo.md for the quantified
experiment findings and the recommendation on
the simplified onboarding screen.

## Tools Used

- Python
- Pandas
- NumPy
- SQLite
- SQL
- SciPy
- Google Colab
- GitHub
