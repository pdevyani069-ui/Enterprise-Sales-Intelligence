import streamlit as st
import pandas as pd
import plotly.express as px


# -------------------------
# Page Config
# -------------------------

st.set_page_config(
    page_title="Enterprise Sales Intelligence",
    layout="wide"
)


# -------------------------
# Load Data
# -------------------------

df = pd.read_csv(
    "data/processed/clean_sales.csv"
)


# -------------------------
# Sidebar Filters
# -------------------------

st.sidebar.title(
    "🚀 Enterprise BI"
)


st.sidebar.info(
    """
    Sales Intelligence Platform

    Built Using:

    • Python
    • Pandas
    • Machine Learning
    • Streamlit
    """
)


region = st.sidebar.multiselect(
    "Select Region",
    df["region"].unique(),
    default=df["region"].unique()
)


category = st.sidebar.multiselect(
    "Select Category",
    df["category"].unique(),
    default=df["category"].unique()
)


df = df[
    (df["region"].isin(region))
    &
    (df["category"].isin(category))
]


# -------------------------
# Title
# -------------------------
st.markdown(
"""

# 📊 Enterprise Sales Intelligence Platform

### AI Powered Business Analytics Dashboard

---

"""
)

st.caption(
    "Business Intelligence | Data Analytics | Sales Insights"
)


# -------------------------
# KPI Section
# -------------------------

total_sales = df["sales"].sum()

total_profit = df["profit"].sum()

orders = df["order_id"].nunique()

customers = df["customer_id"].nunique()


c1,c2,c3,c4 = st.columns(4)


c1.metric(
    "Revenue",
    f"${total_sales:,.0f}"
)

c2.metric(
    "Profit",
    f"${total_profit:,.0f}"
)

c3.metric(
    "Orders",
    orders
)

c4.metric(
    "Customers",
    customers
)



# -------------------------
# Monthly Trend
# -------------------------

monthly = (

df.groupby("order_month")
["sales"]
.sum()
.reset_index()

)


fig = px.line(
    monthly,
    x="order_month",
    y="sales",
    markers=True,
    title="Monthly Sales Trend"
)


st.plotly_chart(
    fig,
    use_container_width=True
)



# -------------------------
# Category + Region
# -------------------------

left,right = st.columns(2)


with left:


    cat_sales = (

        df.groupby("category")
        ["sales"]
        .sum()
        .reset_index()

    )


    fig1 = px.bar(
        cat_sales,
        x="category",
        y="sales",
        title="Category Revenue"
    )


    st.plotly_chart(
        fig1,
        use_container_width=True
    )



with right:


    region_sales = (

        df.groupby("region")
        ["sales"]
        .sum()
        .reset_index()

    )


    fig2 = px.pie(
        region_sales,
        names="region",
        values="sales",
        title="Regional Sales Share"
    )


    st.plotly_chart(
        fig2,
        use_container_width=True
    )


# -------------------------
# Customer Analytics
# -------------------------

st.subheader(
    "Top Customers"
)


customers = (

df.groupby(
"customer_name"
)
["sales"]
.sum()
.sort_values(
ascending=False
)
.head(10)

)


st.dataframe(
    customers
)


# -------------------------
# AI Style Insights
# -------------------------

st.subheader(
    "AI Business Insights"
)


best_region = (

df.groupby("region")
["sales"]
.sum()
.idxmax()

)


best_category = (

df.groupby("category")
["profit"]
.sum()
.idxmax()

)


st.success(
    f"Highest revenue generated from {best_region} region"
)


st.info(
    f"Most profitable category is {best_category}"
)
# -------------------------
# ML Sales Prediction
# -------------------------

import joblib


st.divider()


st.header(
    "🤖 AI Sales Forecasting"
)


model = joblib.load(
    "models/sales_model.pkl"
)


col1, col2 = st.columns(2)


with col1:

    quantity = st.number_input(
        "Quantity",
        min_value=1,
        value=5
    )


    discount = st.number_input(
        "Discount",
        min_value=0.0,
        value=0.2
    )



with col2:

    profit = st.number_input(
        "Expected Profit",
        value=100
    )


    month = st.number_input(
        "Month",
        min_value=1,
        max_value=12,
        value=7
    )



if st.button(
    "Predict Sales"
):


    input_data = pd.DataFrame(
        {
            "quantity":[quantity],
            "discount":[discount],
            "profit":[profit],
            "order_month":[month]
        }
    )


    prediction = model.predict(
        input_data
    )


    st.success(

        f"Predicted Sales: ${prediction[0]:,.2f}"

    )