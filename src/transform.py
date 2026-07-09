import pandas as pd


def transform_data(df):

    print("\nStarting Data Cleaning...")

    # ------------------------
    # Remove duplicate rows
    # ------------------------

    before = df.shape[0]

    df = df.drop_duplicates()

    after = df.shape[0]

    print(
        "Duplicates Removed:",
        before-after
    )


    # ------------------------
    # Fix column names
    # ------------------------

    df.columns = (
        df.columns
        .str.lower()
        .str.replace(" ", "_")
        .str.replace("-", "_")
    )


    # ------------------------
    # Date conversion
    # ------------------------

    df["order_date"] = pd.to_datetime(
        df["order_date"]
    )

    df["ship_date"] = pd.to_datetime(
        df["ship_date"]
    )


    # ------------------------
    # Create new features
    # ------------------------

    df["profit_margin"] = (
        df["profit"] / df["sales"]
    ) * 100


    df["order_year"] = (
        df["order_date"].dt.year
    )


    df["order_month"] = (
        df["order_date"].dt.month
    )


    print(
        "Cleaning Completed"
    )


    return df



if __name__ == "__main__":


    df = pd.read_csv(
        "data/raw/Sample - Superstore.csv",
        encoding="latin1"
    )


    clean_df = transform_data(df)


    clean_df.to_csv(
        "data/processed/clean_sales.csv",
        index=False
    )


    print(
        "Clean file saved successfully"
    )