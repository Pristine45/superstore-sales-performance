# Superstore-sales-performance

Superstore sales analysis: data claening in MySQL and a 4-page Power BI dashboard exploring sales, profit, discounts, products, regions and customers

# Superstore Sales Performance Dashboard

An end-to-end analysis of Sample Superstore data: cleaned in MySQL and visualised in Power BI.

## Key metrics

| Sales | Profit | Margin | Quantity | Avg discount |
|---|---|---|---|---|
| $2.30M | $286.24K | 12.5% | 37.82K | 15.6% |

## Key insights

- Orders discounted 30% or more lost about $135K in total.
- Tables, Bookcases and Supplies are loss-making sub-categories.
- Furniture brings 32% of sales but only a 2.5% margin.
- Texas, Ohio, Pennsylvania and Illinois record the largest losses.
- West leads on sales and profit; Central has the thinnest margin (7.9%).

## Recommendations

- Cap routine discounts at 20% and require approval above that.
- Review pricing for Tables, Bookcases and Machines.
- Investigate discounting in the loss-making states.

## Dashboard

### Overview
![Overview](images/1__Overview.png)

### Products
![Products](images/2__Products.png)

### Geography
![Geography](images/3__Geography.png)

### Customers
![Customers](images/4__Customers.png)

## Repository files

- `cleaning.sql`: data cleaning script
- `cleaned_sample_store.csv`: cleaned dataset (9,977 rows)
- `images/`: dashboard screenshots

## Author

Sadiq Kabiru Samuel, Data Analyst
