# 🏥 Hospital Data Analysis Using dbt and PostgreSQL

An end-to-end data transformation and data quality validation project built using **dbt Core, PostgreSQL, SQL, and YAML**.

The project transforms raw hospital patient data into a structured, standardized, and analytics-ready dataset using SQL-based transformations.

It demonstrates modern data engineering concepts, including data modeling, source configuration, data transformation, data quality testing, model dependencies, and automated documentation.

---

## 📌 Project Overview

Healthcare datasets contain important information about patient demographics, medical conditions, hospital procedures, treatment costs, readmissions, clinical outcomes, and patient satisfaction.

Raw healthcare data often requires cleaning and standardization before it can be used for reporting and analysis.

This project uses **dbt (data build tool)** with PostgreSQL to transform raw hospital data into reliable analytical models.

The project focuses on:

- SQL-based data transformations
- Data standardization
- Patient demographic analysis
- Hospital procedure and cost information
- Readmission status transformation
- Patient satisfaction categorization
- Data quality validation
- dbt model dependencies
- Data documentation

---

## 🚀 Key Features

- PostgreSQL database integration
- dbt Core project configuration
- SQL-based data transformation
- Raw data source definitions
- Patient ID standardization
- Gender encoding
- Hospital stay duration transformation
- Readmission status encoding
- Patient satisfaction categorization
- Model dependencies using `ref()`
- Source references using `source()`
- YAML-based model documentation
- Automated data quality testing
- dbt documentation generation

---

## 🛠️ Technologies Used

| Technology | Purpose |
|------------|---------|
| dbt Core | Data transformation and modeling |
| PostgreSQL | Relational database |
| SQL | Data cleaning and transformation |
| YAML | Model configuration and testing |
| dbt-postgres | PostgreSQL adapter |
| Git | Version control |
| GitHub | Source code management |
| VS Code | Development environment |

### Versions Used

| Component | Version |
|-----------|---------|
| dbt Core | 1.11.6 |
| dbt PostgreSQL Adapter | 1.10.0 |
| PostgreSQL | Version not specified |

---

## 📁 Project Structure

```text
Hospital-Data-Analysis-dbt/
│
├── .dbt/
├── analyses/
├── logs/
├── macros/
├── models/
│   ├── my_first_dbt_model.sql
│   ├── my_second_dbt_model.sql
│   └── schema.yml
│
├── seeds/
├── snapshots/
├── target/
├── tests/
│
├── .gitignore
├── dbt_project.yml
├── hospital data analysis.csv
├── output.txt
└── README.md
```

**Note:** Generated directories such as `target/` and `logs/`, along with local connection configuration, should be excluded from GitHub using `.gitignore`.

The original CSV dataset should only be uploaded if its redistribution is permitted and it contains no sensitive patient information.

---

## 📊 Dataset Description

The project uses a hospital patient dataset containing demographic, clinical, financial, and satisfaction-related information.

### Dataset Columns

| Column | Description |
|--------|-------------|
| Patient_ID | Unique patient identifier |
| Age | Patient age |
| Gender | Patient gender |
| Condition | Medical condition |
| Procedure | Hospital procedure |
| Cost | Procedure cost |
| Length_of_Stay | Hospital stay duration |
| Readmission | Patient readmission status |
| Outcome | Clinical outcome |
| Satisfaction | Patient satisfaction score |

### Data Source

The project references the PostgreSQL source:

```text
Database: hospital_db
Schema: public
Table: patient
```

The dbt source is configured as:

```sql
{{ source('kaggle_data', 'patient') }}
```

---

## 🏗️ Project Architecture

The project follows a SQL-based data transformation workflow.

```text
Hospital CSV Dataset
        |
        v
PostgreSQL Database
(hospital_db)
        |
        v
Raw Patient Table
(public.patient)
        |
        v
dbt Source
(kaggle_data.patient)
        |
        v
First dbt Model
(my_first_dbt_model)
        |
        v
Second dbt Model
(my_second_dbt_model)
        |
        v
Data Quality Tests
        |
        v
Analytics-Ready Data
```

The raw patient table is assumed to have been loaded into PostgreSQL before running dbt.

---

## 🔄 Data Transformation

The main transformation logic is implemented in:

```text
models/my_first_dbt_model.sql
```

### 1. Patient ID Standardization

Converts patient identifiers into text.

```sql
CAST(Patient_ID AS TEXT) AS patient_id
```

### 2. Gender Encoding

Converts gender values into numerical categories.

```sql
CASE
    WHEN Gender = 'Female' THEN 0
    WHEN Gender = 'Male' THEN 1
    ELSE NULL
END AS gender
```

Mapping:

- Female = 0
- Male = 1
- Other or unmatched values = NULL

### 3. Hospital Stay Transformation

Converts numeric hospital stay durations into words.

Examples:

| Original Value | Transformed Value |
|----------------|-------------------|
| 1 | one |
| 2 | two |
| 3 | three |
| 4 | four |
| 5 | five |
| 10 | ten |

Values outside the defined range are converted to text.

### 4. Readmission Encoding

Standardizes readmission values into numerical categories.

```sql
CASE
    WHEN LOWER(TRIM(Readmission)) = 'true' THEN 0
    WHEN LOWER(TRIM(Readmission)) = 'false' THEN 1
    ELSE NULL
END AS readmission
```

Mapping:

- True = 0
- False = 1
- Other values = NULL

**Note:** This project intentionally uses `0` for readmitted patients and `1` for non-readmitted patients.

### 5. Satisfaction Categorization

Converts numeric satisfaction scores into descriptive categories.

| Score | Category |
|-------|----------|
| 1 | Very Dissatisfied |
| 2 | Dissatisfied |
| 3 | Neutral |
| 4 | Satisfied |
| 5 | Very Satisfied |
| Other | Unknown |

### 6. Preserved Columns

The following fields are retained from the source dataset:

- Age
- Condition
- Procedure
- Cost
- Outcome

---

## 🔗 dbt Model Dependencies

The project contains two SQL models.

### Model 1: my_first_dbt_model

This model:

- Reads raw patient records from PostgreSQL
- Standardizes patient IDs
- Encodes gender values
- Transforms hospital stay duration
- Encodes readmission status
- Categorizes satisfaction scores
- Produces a cleaned patient dataset

### Model 2: my_second_dbt_model

This model references the first model using dbt's `ref()` function.

```sql
SELECT *
FROM {{ ref('my_first_dbt_model') }}
WHERE patient_id = '1'
```

The second model retrieves records associated with patient ID `1`.

It demonstrates model dependency management in dbt.

---

## 🧪 Data Quality Testing

The project uses dbt's built-in generic data tests.

Tests are configured in:

```text
models/schema.yml
```

### Implemented Tests

| Column | Test |
|--------|------|
| patient_id | unique |
| patient_id | not_null |
| age | not_null |
| gender | accepted_values |
| cost | not_null |
| length_of_stay | not_null |
| readmission | accepted_values |
| outcome | not_null |
| satisfaction | accepted_values |
| Second model patient_id | not_null |

### Test Execution

Run:

```bash
dbt test
```

### Actual Test Results

The project was tested using:

```text
dbt Core: 1.11.6
PostgreSQL Adapter: 1.10.0
```

Test execution summary:

```text
Found 2 models, 10 data tests, 1 source, 464 macros

Finished running 10 data tests in 3.52 seconds.

Completed successfully

PASS=10
WARN=0
ERROR=0
SKIP=0
NO-OP=0
TOTAL=10
```

### ✅ Result

**All 10 data quality tests passed successfully.**

This validates the configured uniqueness, non-null, and accepted-value constraints on the tested data.

---

## ⚙️ Installation and Setup

### Prerequisites

Install:

- Python
- PostgreSQL
- dbt Core
- dbt-postgres
- Git
- VS Code (optional)

### Step 1: Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/Hospital-Data-Analysis-dbt.git
```

Navigate into the project:

```bash
cd Hospital-Data-Analysis-dbt
```

Replace `YOUR_USERNAME` with your GitHub username.

### Step 2: Install dbt

Install the PostgreSQL adapter:

```bash
python -m pip install dbt-postgres
```

Verify installation:

```bash
dbt --version
```

### Step 3: Configure PostgreSQL

Create a PostgreSQL database:

```sql
CREATE DATABASE hospital_db;
```

The project expects a source table named:

```text
public.patient
```

Load the hospital dataset into this table, ensuring the column names match those referenced in the SQL model.

### Step 4: Configure dbt Profile

Create or update your local dbt `profiles.yml`.

Example:

```yaml
my_project:
  target: dev

  outputs:
    dev:
      type: postgres
      host: localhost
      user: postgres
      password: "{{ env_var('DBT_POSTGRES_PASSWORD') }}"
      port: 5432
      dbname: hospital_db
      schema: public
      threads: 1
```

Set the `DBT_POSTGRES_PASSWORD` environment variable to your PostgreSQL password.

Do not commit passwords or local `profiles.yml` files to GitHub.

### Step 5: Verify Database Connection

Run:

```bash
dbt debug
```

A successful connection should display:

```text
Connection test: [OK connection ok]

All checks passed!
```

---

## ▶️ Running the Project

### Step 1: Parse Project Configuration

```bash
dbt parse
```

### Step 2: Execute dbt Models

```bash
dbt run
```

This builds the configured SQL models in PostgreSQL.

### Step 3: Execute Data Quality Tests

```bash
dbt test
```

### Step 4: Generate Documentation

```bash
dbt docs generate
```

### Step 5: Serve Documentation

```bash
dbt docs serve
```

Open the local URL displayed by dbt to explore model documentation and dependencies.

### Alternative: Build Models and Run Tests

```bash
dbt build
```

This executes selected dbt resources, including models and their associated tests.

---

## 📈 Data Analysis Applications

The transformed hospital dataset can support analysis of:

### Patient Demographics

- Patient age distribution
- Gender distribution
- Patient population characteristics

### Hospital Procedures

- Common medical procedures
- Procedure distribution by condition
- Procedure costs

### Hospital Stay

- Length-of-stay distribution
- Hospital stay patterns by condition
- Relationship between stay duration and cost

### Readmission Analysis

- Readmission distribution
- Readmission patterns by condition
- Readmission trends across patient groups

### Patient Satisfaction

- Satisfaction score distribution
- Satisfaction by procedure
- Satisfaction by clinical outcome

These are potential analytical applications of the transformed data, not additional dashboards or reports implemented in the current project.

---

## 📚 dbt Documentation

The project supports dbt documentation through YAML descriptions.

Documentation includes:

- Source definitions
- SQL models
- Column descriptions
- Data quality tests
- Model dependencies

Generate documentation:

```bash
dbt docs generate
```

View documentation:

```bash
dbt docs serve
```

---

## 🔐 Security and Data Privacy

The project uses hospital-related data.

Before publishing the dataset:

- Verify redistribution permissions.
- Remove sensitive or personally identifiable information.
- Avoid publishing real patient records.
- Keep database credentials private.
- Exclude local connection files from Git.

Recommended `.gitignore`:

```gitignore
target/
dbt_packages/
logs/
.dbt/
profiles.yml

__pycache__/
*.pyc

venv/
.venv/

.env
.env.*
!.env.example

.vscode/
.idea/

.DS_Store
Thumbs.db
```

If the dataset cannot be publicly shared, also add:

```gitignore
hospital data analysis.csv
```

---

## 🔮 Future Enhancements

Potential improvements include:

- Additional staging and mart models
- Patient demographic summary models
- Hospital cost analysis models
- Readmission analytics
- Patient satisfaction reporting
- Advanced data quality tests
- Source freshness monitoring
- Incremental models
- dbt snapshots
- Automated dbt execution
- CI/CD integration using GitHub Actions
- Power BI or Tableau dashboards
- Data lineage documentation

---

## 🎯 Project Objective

The objective of this project is to demonstrate how dbt Core and PostgreSQL can be used to transform raw hospital data into standardized, analytics-ready datasets.

The project emphasizes:

1. SQL-based data transformation
2. Modular dbt modeling
3. PostgreSQL integration
4. Source and model dependencies
5. Automated data quality validation
6. Data documentation

---

## 📌 Project Status

| Component | Status |
|-----------|--------|
| dbt Project Configuration | Completed |
| PostgreSQL Connection | Verified |
| Source Configuration | Completed |
| First SQL Transformation Model | Implemented |
| Second SQL Model | Implemented |
| YAML Model Documentation | Completed |
| Data Quality Tests | 10/10 Passed |
| Documentation Generation | Available, not verified |
| GitHub Repository | Upload pending |

---

## 📄 License

No license has been specified for this project.

---

## 🏁 Conclusion

The Hospital Data Analysis project demonstrates SQL-based data transformation and data quality testing using dbt Core and PostgreSQL.

It transforms raw patient information into a standardized dataset and manages SQL model dependencies using dbt's `source()` and `ref()` functions.

The project successfully passed all 10 configured data quality tests, demonstrating that the transformed data satisfies the implemented validation rules.

**Built using dbt Core, PostgreSQL, SQL, and YAML.**
