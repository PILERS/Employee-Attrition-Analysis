# Who is leaving, and can we spot them early?

An employee attrition analysis in SQL and Python, written for an HR team that has to decide who to talk to first.

![Attrition by job level and overtime](images/overtime_by_level.png)

## What I found

- **Entry-level staff on overtime are the biggest risk.** 52.6% of them left, against 15.8% of entry-level staff without overtime.
- **The first year matters most.** 34.9% of people with 0-1 years at the company left, against about 10% after five years.
- **A risk score helps HR focus.** Checking in with the 20% of employees who score highest reaches 26 of 47 leavers (55%). Picking the same number at random would reach about 9.

## What I fixed from my first version

My first model scored 86.7% accuracy and looked good. Then I checked the confusion matrix: it had predicted that *nobody* would leave, and caught 0 of the 39 people in its test set who did. Only 16% of employees leave, so always guessing "stays" scores well and helps no one.

I rebuilt it with more features and class weighting, and judged it on leavers caught instead of accuracy. Both models below use the same new test set:

| Model | Accuracy | Leavers caught | False alarms | ROC AUC |
|---|---|---|---|---|
| First version | 84.0% | 0 of 47 | 0 | 0.77 |
| This version | 75.2% | 30 of 47 | 56 | 0.80 |

## Files

| File | What it is |
|---|---|
| `attrition_analysis.ipynb` | The full analysis, with results shown |
| `sql/attrition_queries.sql` | The SQL queries (CTE, window function, CASE) |
| `data/employee_attrition.csv` | The dataset |

## Run it

```bash
pip install -r requirements.txt
jupyter notebook attrition_analysis.ipynb
```

## Limits

- The data is IBM's [HR Analytics sample dataset](https://github.com/IBM/employee-attrition-aif360), made up for practice. The numbers do not describe a real company.
- The test set has only 47 leavers, so results could shift by several points on new data.
- These are links, not causes.
- The model uses age, gender and marital status. A real HR team should remove these and check for bias first.
