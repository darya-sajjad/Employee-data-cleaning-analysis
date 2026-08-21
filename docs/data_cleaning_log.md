## Salary

### Issue
The salary column contained the text value `N/A`, preventing the column from being treated consistently as numeric data.

### Decision
`N/A` values were converted to NULL to represent missing salary information.

### Rationale
A missing salary is not equivalent to a salary of zero.

### Validation
Verified that all remaining non-null salary values could be converted to numeric values.