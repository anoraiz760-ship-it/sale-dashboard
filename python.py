# Superstore Sales Data Analysis
# Author: Noraiz
# Date: 2026

# Libraries
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt

# Load Dataset
df = pd.read_csv('')

# --------------------------------------------------
# Data Cleaning
# --------------------------------------------------

df['Order_Date'] = pd.to_datetime(df['Order_Date'])
df['Ship_Date']  = pd.to_datetime(df['Ship_Date'])

df['Sales']    = pd.to_numeric(df['Sales'],    errors='coerce')
df['Profit']   = pd.to_numeric(df['Profit'],   errors='coerce')
df['Quantity'] = pd.to_numeric(df['Quantity'], errors='coerce')
df['Discount'] = pd.to_numeric(df['Discount'], errors='coerce')

df.drop_duplicates(inplace=True)
df.dropna(inplace=True)

df['Year']  = df['Order_Date'].dt.year
df['Month'] = df['Order_Date'].dt.month

print("Dataset loaded successfully.")
print("Total Records:", len(df))

# --------------------------------------------------
# Descriptive Statistics
# --------------------------------------------------

print("\n--- Sales Summary ---")
print("Total Sales:  ", round(df['Sales'].sum(), 2))
print("Total Profit: ", round(df['Profit'].sum(), 2))
print("Average Sales:", round(np.mean(df['Sales']), 2))
print("Max Sales:    ", round(np.max(df['Sales']), 2))
print("Min Sales:    ", round(np.min(df['Sales']), 2))
print("Std Dev:      ", round(np.std(df['Sales']), 2))

# --------------------------------------------------
# Groupby Analysis
# --------------------------------------------------

print("\n--- Category wise Sales ---")
print(df.groupby('Category')['Sales'].sum()
        .sort_values(ascending=False))

print("\n--- Region wise Profit ---")
print(df.groupby('Region')['Profit'].sum()
        .sort_values(ascending=False))

print("\n--- Top 5 Customers ---")
print(df.groupby('Customer_Name')['Sales'].sum()
        .sort_values(ascending=False).head(5))

print("\n--- Segment wise Sales ---")
print(df.groupby('Segment')['Sales'].sum()
        .sort_values(ascending=False))

print("\n--- Year wise Sales ---")
print(df.groupby('Year')['Sales'].sum())

print("\n--- Loss Making Orders ---")
loss = df[df['Profit'] < 0]
print("Total Loss Orders:", len(loss))

# --------------------------------------------------
# Data Visualization
# --------------------------------------------------

fig, axes = plt.subplots(2, 3, figsize=(16, 10))
fig.suptitle('Superstore Sales Analysis', 
             fontsize=18, fontweight='bold')

# Chart 1 - Category wise Sales
cat = df.groupby('Category')['Sales'].sum().sort_values()
axes[0, 0].barh(cat.index, cat.values, color='steelblue')
axes[0, 0].set_title('Category wise Sales')
axes[0, 0].set_xlabel('Total Sales')

# Chart 2 - Region wise Sales
reg = df.groupby('Region')['Sales'].sum().sort_values()
axes[0, 1].barh(reg.index, reg.values, color='coral')
axes[0, 1].set_title('Region wise Sales')
axes[0, 1].set_xlabel('Total Sales')

# Chart 3 - Year wise Sales Trend
year = df.groupby('Year')['Sales'].sum()
axes[0, 2].plot(year.index, year.values,
                marker='o', color='green', linewidth=2)
axes[0, 2].set_title('Year wise Sales Trend')
axes[0, 2].set_xlabel('Year')
axes[0, 2].grid(True)

# Chart 4 - Segment Pie Chart
seg = df.groupby('Segment')['Sales'].sum()
axes[1, 0].pie(seg.values, labels=seg.index,
               autopct='%1.1f%%',
               colors=['steelblue', 'coral', 'green'])
axes[1, 0].set_title('Segment wise Sales')

# Chart 5 - Top 10 Sub Categories
sub = df.groupby('Sub_Category')['Sales'].sum()\
        .sort_values(ascending=False).head(10)
axes[1, 1].bar(sub.index, sub.values, color='purple')
axes[1, 1].set_title('Top 10 Sub Categories')
axes[1, 1].tick_params(axis='x', rotation=45)

# Chart 6 - Sales vs Profit
axes[1, 2].scatter(df['Sales'], df['Profit'],
                   alpha=0.5, color='orange')
axes[1, 2].set_title('Sales vs Profit')
axes[1, 2].set_xlabel('Sales')
axes[1, 2].set_ylabel('Profit')
axes[1, 2].grid(True)

plt.tight_layout()
plt.savefig(r'C:\Users\noraiz\Desktop\analysis.png', dpi=150)
plt.show()

print("\nAnalysis completed successfully.")
print("Chart saved to Desktop.")