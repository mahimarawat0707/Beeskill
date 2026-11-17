import pandas as pd

# Save the assignment sheet as sales.csv (File > Download > CSV) next to this script
df = pd.read_csv("sales.csv")

# 1. Load a CSV and display basic info
print(df.head())
df.info()
print(df.describe())

# 2. Handle missing values and duplicates
print("Missing values:\n", df.isna().sum())
print("Duplicate rows:", df.duplicated().sum())
df = df.drop_duplicates()
for col in df.columns:
    if pd.api.types.is_numeric_dtype(df[col]):
        df[col] = df[col].fillna(df[col].median())
    else:
        df[col] = df[col].fillna("Unknown")

# 3. Total revenue by category
print(df.groupby("category")["total_price"].sum().sort_values(ascending=False))

# 4. Sort by multiple columns (category A-Z, then highest revenue first)
print(df.sort_values(["category", "total_price"], ascending=[True, False]).head(20))

# 5. Correlation matrix for numerical columns (order_id is only a label)
print(df.select_dtypes("number").drop(columns="order_id").corr().round(2))
