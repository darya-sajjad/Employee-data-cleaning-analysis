# Data Quality Assessment

## Dataset Overview

- **Dataset:** Messy Employee Dataset
- **Total records:** 1,020
- **Total columns:** 12
- **Initial storage:** PostgreSQL table `employees_raw`

## Initial Findings

### 1. Missing Age Values

**Issue:**  
The `age` column contains missing values.

**Finding:**  
211 out of 1,020 records have a missing age value.

**Current representation:**  
Missing values are represented as `NULL` in PostgreSQL.

**Status:**  
Further investigation required before deciding how to handle missing age values.

**Validation:**
- Non-missing age values were successfully converted to integers.
- Minimum age: 25
- Maximum age: 40
- No non-numeric or obviously invalid age values were identified.

**Remaining Issue:**
211 employee records have missing age values. A cleaning strategy will need to be determined.

### 2. Missing Values Across Other Columns

A missing value assessment was performed across all columns in the dataset.

**Finding:**
- The `age` column is the only column containing SQL `NULL` values.
- `age` contains 211 missing values.
- All other columns contain 0 SQL `NULL` values.

**Note:**
Some columns may contain placeholder text values, such as `N/A`, which are not counted as `NULL` and require separate investigation.

### 3. Exact Duplicate Records

An exact duplicate check was performed by grouping records across all 12 columns.

**Finding:**
- No exact duplicate records were found.

**Note:**
This check only identifies rows where every column contains identical values. Further investigation is required to identify potential duplicate employee records based on identifiers or key attributes.

### 4. Employee Identifier Uniqueness

The `employee` column was evaluated for uniqueness.

**Finding:**
- Total records: 1,020
- Unique employee values: 1,020
- No duplicate employee identifiers were found.

**Conclusion:**
Each record has a unique value in the `employee` column, suggesting that each row represents a distinct employee record.

### 5. Department and Region Consistency

The `department_region` column was reviewed for inconsistent category values and hidden leading or trailing whitespace.

**Finding:**
- No obvious inconsistencies were identified among the distinct values.
- No leading or trailing whitespace was detected.

**Conclusion:**
No cleaning action is currently required for the `department_region` column.

### 6. Status Consistency

The `status` column was reviewed for inconsistent category values and hidden leading or trailing whitespace.

**Finding:**
- No inconsistent category values were identified.
- No leading or trailing whitespace was detected.

**Conclusion:**
No cleaning action is currently required for the `status` column.

### 7. Performance Consistency

The `` column was reviewed for inconsistent category values and hidden leading or trailing whitespace.

**Finding:**
- No inconsistent category values were identified.
- No leading or trailing whitespace was detected.

**Conclusion:**
No cleaning action is currently required for the `performance` column.

### 8. Remote work Consistency

The `remote_work` column was reviewed for inconsistent category values and hidden leading or trailing whitespace.

**Finding:**
- No inconsistent category values were identified.
- No leading or trailing whitespace was detected.

**Conclusion:**
No cleaning action is currently required for the `remote_work` column.

### 9. Salary Missing Value Representation

The `salary` column was investigated for missing or non-numeric placeholder values.

**Finding:**
- 24 records contain the value `N/A`.
- No SQL `NULL` values were found in the column.
- Remaining values appear to contain numeric salary values.

**Issue:**
The use of `N/A` represents missing or unavailable salary information as text, which prevents the column from being treated consistently as numeric data.

**Status:**
Further validation and cleaning will be performed during the data-cleaning phase.

**Validation:**
A pattern check confirmed that all non-`N/A` salary values follow a valid numeric format. The `N/A` values are the only identified non-numeric entries.

### 10. Join Date Format

The `join_date` column was reviewed for missing values and inconsistent date formats.

**Finding:**
- No missing values were identified.
- All date values follow a consistent `M/D/YYYY` format, allowing one or two digits for the month and day.
- Multiple employees may share the same join date, which is expected and does not indicate a data-quality issue.

**Conclusion:**
No source-format inconsistency was identified. During the cleaning phase, the values will be converted from text to a PostgreSQL `DATE` data type to support proper date-based analysis.

### 11. Phone Number Format

The `phone` column was investigated for formatting and length consistency.

**Findings:**
- All 1,020 phone values begin with a leading `-` character.
- After removing the leading `-`, the number of digits varies:

| Digit Count | Record Count |
|-------------|-------------:|
| 7           | 2            |
| 8           | 12           |
| 9           | 78           |
| 10          | 928          |

**Issue:**
The phone values contain an unexpected leading negative sign, and the numeric portion has inconsistent lengths.

**Limitation:**
The dataset does not provide a country or phone-number standard, so it is not possible to determine with confidence whether the different digit lengths are invalid.

**Status:**
The leading `-` will be evaluated as a formatting issue during cleaning. No assumptions will be made about adding or removing digits.

### 12. Email Format Validation

The `email` column was checked for obvious structural formatting issues.

**Finding:**
- No email values failed the basic email format validation.
- No missing email values were identified.

**Conclusion:**
No obvious email formatting issues were found.

**Note:**
This validation checks only the structure of the email addresses and does not verify whether the addresses actually exist or are active.

### 13. Employee Identifier Validation

The `employee` column was checked for missing, empty, and duplicate values.

**Findings:**
- No missing or empty employee identifiers were found.
- All 1,020 employee identifiers are unique.
- Sample values follow a consistent `EMP` followed by numeric digits pattern.

**Conclusion:**
The `employee` column appears suitable for use as a unique record identifier.