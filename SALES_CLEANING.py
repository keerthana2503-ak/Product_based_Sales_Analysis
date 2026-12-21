import pandas as pd

df = pd.read_csv("sales_dataset_4000_rows.csv", parse_dates=["Order_Date"])

print(df.isna().sum())
print(df.duplicated("Order_ID").sum())
df["Year"]       = df["Order_Date"].dt.year
df["Month_No"]   = df["Order_Date"].dt.month
df["Month_Name"] = df["Order_Date"].dt.strftime("%b")
df["Quarter"]    = "Q" + df["Order_Date"].dt.quarter.astype(str)
df["Unit_Price"] = (df["Sales_Amount"] / df["Quantity"]).round(2)
df["Order_Size"] = pd.cut(df["Sales_Amount"],
                          bins=[0, 2000, 8000, float("inf")],
                          labels=["Small", "Medium", "Large"])

df.to_csv("sales_clean.csv", index=False)
df.to_excel("sales_clean.xlsx", index=False)
