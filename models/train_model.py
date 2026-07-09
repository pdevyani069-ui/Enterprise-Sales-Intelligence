import pandas as pd
import joblib

from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestRegressor
from sklearn.metrics import mean_absolute_error


# Load data

df = pd.read_csv(
    "data/processed/clean_sales.csv"
)


# Features

X = df[
    [
        "quantity",
        "discount",
        "profit",
        "order_month"
    ]
]


# Target

y = df["sales"]



# Split Data

X_train, X_test, y_train, y_test = train_test_split(

    X,
    y,
    test_size=0.2,
    random_state=42

)



# Model

model = RandomForestRegressor(

    n_estimators=100,
    random_state=42

)


model.fit(
    X_train,
    y_train
)



# Prediction Test

predictions = model.predict(
    X_test
)



error = mean_absolute_error(

    y_test,
    predictions

)


print(
    "Model MAE:",
    error
)



# Save Model

joblib.dump(

    model,
    "models/sales_model.pkl"

)


print(
    "Model Saved Successfully"
)