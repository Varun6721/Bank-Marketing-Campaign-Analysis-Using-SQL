# Data Dictionary

The project uses the supplied `bank_market.csv` file. It contains 45,211 rows and 18 columns.

| Column | Meaning |
|---|---|
| `Cust_num` | Customer identifier |
| `age` | Customer age |
| `job` | Occupation category |
| `marital` | Marital status |
| `education` | Education category |
| `default` | Whether credit is in default (`yes`/`no`) |
| `balance` | Account balance |
| `housing` | Housing loan indicator (`yes`/`no`) |
| `loan` | Personal loan indicator (`yes`/`no`) |
| `contact` | Contact communication type |
| `day` | Day of month of last contact |
| `month` | Month of last contact |
| `duration` | Last contact duration in seconds |
| `campaign` | Number of contacts during the current campaign |
| `pdays` | Days since a previous campaign contact; `-1` indicates no prior contact recorded in this field |
| `previous` | Number of contacts before the current campaign |
| `poutcome` | Outcome of the previous campaign |
| `y` | Whether the customer subscribed to a term deposit (`yes`/`no`) |

## Data quality checks

- Rows: 45,211
- Columns: 18
- Duplicate full rows detected: 0
- Missing values detected by pandas: 0
- `y = 'yes'`: 5,289
- `y = 'no'`: 39,922
- Overall subscription rate: approximately 11.70%

The text value `unknown` is present in some categorical fields. It is a recorded category in this file, not a SQL `NULL` value. The meaning of `pdays = -1` should be preserved when interpreting prior campaign contact history.
