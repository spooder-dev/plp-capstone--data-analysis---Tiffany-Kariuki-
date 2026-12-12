# Healthcare Resource Allocation Across Kenyan Counties

## Project Overview

This project analyses healthcare service delivery across 47 Kenyan counties to identify areas experiencing the greatest pressure on healthcare resources.

The analysis focuses on patient demand, healthcare workforce availability, hospital capacity and service efficiency to support evidence-based resource allocation decisions.

A synthetic healthcare dataset was generated to simulate monthly county-level healthcare statistics from 2016 to 2025.

---

## Business Problem

Healthcare decision-makers need evidence to determine which counties require additional investment in healthcare resources.

The key question addressed in this project is:

**Which counties are experiencing the highest healthcare pressure and should be prioritised for additional healthcare resources?**

---

## Stakeholder

The intended stakeholder is a healthcare planning team responsible for allocating resources such as:

- Medical staff
- Hospital beds
- Healthcare funding
- Service improvement initiatives

---

## Analytical Questions

This project answers the following questions:

1. Which counties experience the highest patient demand?
2. Which counties have the longest patient waiting times?
3. Are healthcare staffing levels associated with service efficiency?
4. Which counties have the highest hospital bed occupancy?
5. Which counties should receive priority healthcare investment?

---

# Key Findings

The analysis identified differences in healthcare pressure across counties.

Major findings include:

- Healthcare demand varies significantly across counties.
- Counties with higher patient volumes experience increased pressure on healthcare services.
- Bed occupancy levels indicate differences in infrastructure capacity.
- The Healthcare Pressure Index identified **Kilifi County** as experiencing the highest overall healthcare pressure.

---

# Healthcare Pressure Index

A Healthcare Pressure Index (HPI) was created by combining:

- Patient volume
- Patient waiting time
- Bed occupancy rate
- Patient-to-doctor ratio

Higher HPI values indicate counties experiencing greater healthcare system pressure.

---

# Tools Used

## Programming and Analysis

- Python
- pandas
- NumPy
- Matplotlib
- SciPy

## Database

- SQLite
- SQL

## Visualisation

- Python visualisations
- Dashboard-ready analysis

## Development Environment

- Google Colab
- GitHub

---

# Repository Structure

```
.
├── data/
│   ├── raw/
│   ├── processed/
│   └── README.md
│
├── notebooks/
│   ├── 01_cleaning.ipynb
│   ├── 02_eda.ipynb
│   └── 03_analysis.ipynb
│
├── src/
│   └── cleaning.py
│
├── sql/
│   └── queries.sql
│
├── reports/
│   ├── executive_summary.md
│   └── stakeholder_summary.xlsx
│
└── requirements.txt
```

---

# How to Run the Project

Clone the repository:

```bash
git clone <repository-url>
```

Install dependencies:

```bash
pip install -r requirements.txt
```

Run the notebooks in order:

1. `01_cleaning.ipynb`
2. `02_eda.ipynb`
3. `03_analysis.ipynb`

---

# Data Source

This project uses a synthetic healthcare dataset generated for educational analytics purposes.

The dataset does not contain real patient information.

---

# Ethics and Privacy

The dataset contains simulated healthcare statistics and does not represent identifiable individuals.

No personal identifiers were included. All outputs are aggregated at county level to avoid identifying individual patients.

---
# Project Workflow

The project follows a complete analytics lifecycle:

1. Data generation and collection
2. Data quality assessment
3. Data cleaning and transformation
4. Exploratory data analysis
5. SQL-based analysis
6. Statistical testing
7. Insight generation and recommendations

The final outputs support evidence-based healthcare resource allocation decisions.
---
---

# Author

**Tiffany Wangui Kariuki**

Data Analytics Portfolio Project

GitHub: <your-github-link>

LinkedIn: <your-linkedin-link>
