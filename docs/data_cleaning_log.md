## Age

### Issue

The age column contains 211 missing values out of 1,020 records.

### Decision

Missing age values will be preserved as NULL. Valid age values will be converted to an integer data type.

### Rationale

There is insufficient information to accurately infer the ages of individual employees. Replacing missing values with an estimated value would introduce artificial data into the dataset.

### Validation

The cleaned age column should contain integer values or NULL only.


## Salary

### Issue

The salary column contained the text value `N/A`, preventing the column from being treated consistently as numeric data.

### Decision

`N/A` values were converted to NULL to represent missing salary information.

### Rationale

A missing salary is not equivalent to a salary of zero.

### Validation

Verified that all remaining non-null salary values could be converted to numeric values.

## Phone

### Issue

All 1,020 phone values contained a leading `-` character. After removing the leading character, the numeric portions varied between 7 and 10 digits.

### Decision

The leading `-` character will be removed from all phone values. No digits will be added, removed, or modified.

### Rationale

The dataset does not provide sufficient information to determine the intended phone-number standard. Removing the consistent leading `-` corrects the formatting issue without making assumptions about the correct number of digits.

### Validation

The cleaned phone values should not begin with `-`, and the original numeric digits should otherwise remain unchanged.

## Join Date

### Issue

The `join_date` column was stored as text rather than a date data type.

### Decision

All `join_date` values will be converted from text to the PostgreSQL `DATE` data type.

### Rationale

The dates follow a consistent `M/D/YYYY` format and can be reliably converted to proper date values. Using the `DATE` data type allows accurate sorting, filtering, and date-based analysis.

### Validation

All 1,020 `join_date` values should successfully convert to the `DATE` data type without producing missing or invalid values.

## Cleaning Summary

The raw employee dataset was cleaned successfully while preserving the original `employees_raw` table.

A new `employees_cleaned` table was created with the following transformations:

- Missing age values were preserved as `NULL` and valid ages were converted to `INTEGER`.
- `N/A` salary values were converted to `NULL`, and valid salary values were converted to `NUMERIC`.
- The leading `-` character was removed from phone values without altering the remaining digits.
- `join_date` values were converted from `TEXT` to the PostgreSQL `DATE` data type.

### Final Validation

The cleaned dataset was validated to confirm that:

- The row count remained 1,020.
- 211 missing age values were preserved as `NULL`.
- 24 missing salary values were represented as `NULL`.
- No phone values retained the leading `-` character.
- Phone digit lengths were preserved after cleaning.
- All join dates were successfully converted to valid `DATE` values.
- The original `employees_raw` table remained unchanged.

**Conclusion:**

The raw dataset was cleaned successfully, the original data was preserved, and the cleaned dataset was validated.