
import pandas as pd

def clean_hospital_data(df):
    """
    Cleans the hospital dataset and returns
    the cleaned dataframe together with a cleaning log.
    """

    cleaning_log = []

    rows_before = len(df)

    # Remove duplicate rows
    duplicates = df.duplicated().sum()
    if duplicates > 0:
        df = df.drop_duplicates()
        cleaning_log.append(f"Removed {duplicates} duplicate rows.")
    else:
        cleaning_log.append("No duplicate rows found.")

    # Convert date column
    df["date"] = pd.to_datetime(df["date"])

    cleaning_log.append("Converted date column to datetime.")

    # Numeric columns
    numeric_columns = [
        "patients",
        "doctors",
        "nurses",
        "clinical_officers",
        "hospital_beds",
        "occupied_beds",
        "waiting_time_minutes",
        "medicine_stockout_days",
        "maternal_cases",
        "emergency_cases",
        "referrals",
        "budget_million_kes"
    ]

    for column in numeric_columns:

        negative_values = (df[column] < 0).sum()

        if negative_values > 0:
            df.loc[df[column] < 0, column] = 0
            cleaning_log.append(
                f"Corrected {negative_values} negative values in {column}."
            )

    cleaning_log.append("Checked numeric columns for negative values.")

    rows_after = len(df)

    cleaning_log.append(f"Rows before cleaning: {rows_before}")
    cleaning_log.append(f"Rows after cleaning: {rows_after}")

    return df, cleaning_log
