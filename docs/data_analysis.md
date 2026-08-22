# Employee Data Analysis

## Dataset Overview

The cleaned dataset contains 1,020 employee records.

The dataset includes:

- 36 department-region combinations
- 3 employment status categories
- 4 performance categories
- 2 remote work categories

### Salary Overview

| Metric | Salary |
|---|---:|
| Minimum | 5,007.32 |
| Maximum | 11,971.65 |
| Average | 8,155.06 |
| Median | 8,547.87 |

The median salary is higher than the average salary, suggesting that lower salary values may be pulling the overall average downward.

## Department and Region Analysis

The largest department-region combination was **HR-Florida**, with 41 employees.

The smallest department-region combination was **Cloud Tech-Illinois**, with 16 employees.

### Salary by Department-Region

The department-region combination with the highest average salary was **Admin-Illinois**, with an average salary of 9,283.15.

The lowest average salary was found in **Finance-Illinois**, at 7,507.70.

An interesting variation was observed within the same departments across different regions. For example, **Admin-Illinois** had one of the highest average salaries, while **Admin-New York** appeared among the lowest.

This indicates that average salary varies across department-region combinations, although the dataset does not provide enough information to determine the cause of these differences.

## Workforce Distribution

### Employment Status

Employment status was relatively evenly distributed:

| Status | Employee Count | Percentage |
|---|---:|---:|
| Pending | 356 | 34.90% |
| Active | 352 | 34.51% |
| Inactive | 312 | 30.59% |

The distribution across the three employment status categories was relatively balanced.

### Remote Work

The workforce was almost evenly split between remote and non-remote employees.

| Remote Work | Employee Count | Percentage |
|---|---:|---:|
| True | 513 | 50.29% |
| False | 507 | 49.71% |

Only six more employees worked remotely than non-remotely.

### Performance

Performance categories were also relatively evenly distributed:

| Performance | Employee Count | Percentage |
|---|---:|---:|
| Good | 270 | 26.47% |
| Average | 267 | 26.18% |
| Excellent | 267 | 26.18% |
| Poor | 216 | 21.18% |

The **Poor** performance category contained fewer employees than the other three categories.

## Salary and Remote Work

Salary was compared between remote and non-remote employees.

| Remote Work | Employees with Salary | Average Salary | Median Salary |
|---|---:|---:|---:|
| False | 495 | 85,842.15 | 86,618.37 |
| True | 501 | 84,476.19 | 84,894.52 |

Non-remote employees had a higher average salary than remote employees, with a difference of 1,365.96.

The median salary was also higher for non-remote employees by 1,723.85.

This suggests that non-remote employees in this dataset tend to have somewhat higher salaries than remote employees. However, the dataset does not provide enough information to determine why this difference exists.

## Salary and Employment Status

Salary was compared across the three employment status categories.

| Status | Employees with Salary | Average Salary | Median Salary |
|---|---:|---:|---:|
| Pending | 353 | 85,735.20 | 86,653.96 |
| Active | 343 | 85,129.26 | 85,233.55 |
| Inactive | 300 | 84,501.91 | 83,945.62 |

Pending employees had the highest average salary at 85,735.20, while Inactive employees had the lowest at 84,501.91.

The difference between the highest and lowest average salary was 1,233.29.

Median salaries followed a similar pattern, with Pending employees having the highest median salary and Inactive employees having the lowest.

Overall, the analysis shows moderate salary differences across employment status categories. However, the dataset does not provide enough information to explain why these differences exist.

## Salary by Age

Salary was compared across the available employee age groups.

| Age | Average Salary | Median Salary |
|---:|---:|---:|
| 25 | 83,143.60 | 83,787.24 |
| 30 | 84,206.80 | 83,149.95 |
| 35 | 84,229.44 | 84,326.24 |
| 40 | 88,462.38 | 91,798.14 |

Employees aged 25, 30, and 35 had relatively similar average salaries.

Employees aged 40 had the highest average salary at 88,462.38 and the highest median salary at 91,798.14.

The difference between the average salary of employees aged 25 and those aged 40 was 5,318.78.

This suggests that employees aged 40 in this dataset tend to have higher salaries than the other available age groups. However, the dataset does not provide enough information to determine the reason for this difference.