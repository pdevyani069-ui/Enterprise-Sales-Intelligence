import pandas as pd


def extract_data():

    df = pd.read_csv(
        "data/raw/Sample - Superstore.csv",
        encoding="latin1"
    )

    print("Dataset Loaded Successfully")

    print("Rows:", df.shape[0])
    print("Columns:", df.shape[1])

    print("\nColumns:")
    print(df.columns)

    print("\nFirst 5 Records:")
    print(df.head())

    return df


extract_data()