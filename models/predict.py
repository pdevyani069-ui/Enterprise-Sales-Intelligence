import joblib
import pandas as pd


model = joblib.load(

"models/sales_model.pkl"

)


sample = pd.DataFrame(

{

"quantity":[5],

"discount":[0.2],

"profit":[100],

"order_month":[7]

}

)


prediction = model.predict(sample)


print(
    "Predicted Sales:",
    prediction[0]
)