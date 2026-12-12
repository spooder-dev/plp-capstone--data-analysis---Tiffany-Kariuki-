# Data Documentation

## Dataset Description

This project uses a synthetic healthcare dataset created to analyse healthcare resource allocation across Kenyan counties.

The dataset contains monthly healthcare indicators from January 2016 to December 2025.

---

## Files

### counties.csv

Contains county reference information.

Fields:

- county_id
- county name
- region

---

### hospital_statistics.csv

Contains monthly healthcare statistics.

Fields include:

- county_id
- date
- patients
- doctors
- nurses
- clinical officers
- hospital beds
- occupied beds
- waiting time
- medicine stockouts
- maternal cases
- emergency cases
- referrals
- healthcare budget

---

## Data Grain

The hospital statistics table has one record per:

**County × Month**

---

## Data Source and Licence

The dataset was generated specifically for this educational project.

No real patient information was used.

---

# Ethics and Privacy Statement

The dataset does not contain personal identifiers such as:

- Names
- National identification numbers
- Phone numbers
- Individual medical records

Healthcare statistics are aggregated at county level.

The published analysis cannot identify individual patients because all results are based on aggregated county-level indicators.
