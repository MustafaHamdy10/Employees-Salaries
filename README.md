# Employees Salaries Analysis

Workforce and compensation analysis of **10,000 employee records** across 5 departments: demographics, pay, performance, promotion eligibility, training, and overtime. Built with SQL Server, Python, and Power BI.

## Business Questions
- How is the workforce split by department, work location, and gender?
- How do salary and bonus differ by department, gender, and location?
- Does performance relate to pay, bonus, training, certifications, or overtime?
- Who is eligible for promotion, and does eligibility follow performance?
- Which departments work the most overtime and receive the most training?

## Dataset
- **Source:** Employee HR dataset (`EmployeesSalaries.xlsx`)
- **Size:** 10,000 rows × 15 columns, no missing values, no duplicate rows
- **Period:** joining dates from 2000 to 2025
- **Columns:** First_Name, Last_Name, Employee_ID, Gender, Joining_Date, Department, Work_Location, Performance_Score (1-10), Promotion_Eligibility, Manager_ID, Training_Hours, Certification_Count, Overtime_Hours, Salary, Bonus

## Tools
| Tool | Used for |
|------|----------|
| SQL Server (T-SQL) | Demographics, salary & bonus, performance, training, management queries (CTEs, window functions) |
| Python (pandas, NumPy, matplotlib, seaborn) | EDA, department & location summaries, gender pay gap, correlations, hiring trend |
| Power BI | 2-page dashboard: Workforce and Compensation analysis, with slicers |
| Excel | Raw data |

## Process
1. **Overview:** shape, nulls, data types, descriptive statistics.
2. **Department & location analysis:** headcount, total and average salary, performance.
3. **Compensation:** top earners, total compensation (salary + bonus), gender pay gap by department.
4. **Performance & promotion:** performance by department, promotion eligibility vs. performance and training.
5. **Training & overtime:** correlations, overtime by department.
6. **Hiring trend:** employees joined per year.
7. **Dashboard:** Workforce Analysis and Compensation Analysis pages.

## Key Findings
- **Pay:** average salary is **90,737** (range 30,003-149,999) and average bonus is **5,420**.
- **Pay is flat across groups:** average salary by department only ranges from 90,015 (Marketing) to 91,154 (Finance). Women and men earn almost the same (90,763 vs. 90,711), and so do work locations (about 90.5K-91.2K).
- **No link between performance and rewards:** salary, bonus, and overtime hours are nearly the same at every performance score (1-10). Correlations between salary, performance, training, certifications, and overtime are all close to 0 (below 0.03).
- **Workforce mix:** Sales is the largest department (43.8% of records), then IT (16.4%), and Finance, HR, and Marketing (13.3% each). Remote is the most common location (63.9%), then Office (26.9%) and Hybrid (9.1%). Gender is balanced: Male 50.1%, Female 49.9%.
- **Promotion eligibility is driven by department, not performance:** IT (88.6%) and Sales (81.4%) are far above Finance, HR, and Marketing (38.9% each). Eligible and non-eligible employees have almost the same average performance (5.43 vs. 5.56) and training hours (about 100).
- **Overtime and training:** average overtime is 25.09 hours and average training is 100 hours per employee, with no meaningful difference between performance levels.
- **Hiring:** about 320 employees joined per year in most years, but **2019, 2020, 2022, 2023, and 2025 are about double (about 630 each)**.

## Data Quality Notes
- `Employee_ID` is **not unique**: the 10,000 records share only **3,653 distinct IDs**, and records with the same ID have different names, departments, and salaries. This analysis treats **each row as one employee record**. Counting distinct IDs (as in some SQL queries) gives 3,653 and understates the headcount.
- Because the relationships between variables are almost zero, the dataset looks synthetic, so the conclusions describe this dataset, not a real company.

## Dashboard
**Workforce Analysis**
![Workforce Analysis](Screenshots/Workforce_Analysis.png)

**Compensation Analysis**
![Compensation Analysis](Screenshots/Compensation_Analysis.png)

Full dashboard export: [EmployeesSalaries.pdf ](PowerBI/EmployeesSalaries.pdf)


## Project Structure
```text
├── Data/
│   └── EmployeesSalaries.xlsx                # Raw dataset
├── Python/
│   └── EmployeesSalaries.ipynb              # Python EDA notebook
├── SQL/
│   └── EmployeesSalaries.sql               # SQL Server analysis queries
├── PowerBI/
│   ├── EmployeesSalaries.pbix               # Interactive Power BI dashboard
│   └── EmployeesSalaries.pdf                # Dashboard PDF export
├── Screenshots/
│   └── Compensation_Analysis.png           # High-resolution dashboard image
|   └── Workforce_Analysis.png 
└── README.md                               # Project documentation
```

## How to Run
1. **SQL:** import the Excel file into SQL Server as `EmployeesSalaries` and run `EmployeesSalaries.sql`.
2. **Python:** `pip install pandas numpy matplotlib seaborn openpyxl`, open the notebook, and update the file path in the first cell.
3. **Power BI:** open the `.pbix` file in Power BI Desktop.

## Author
**Mustafa Hamdy**: Junior Data Analyst
mustafahamdy1010@gmail.com
