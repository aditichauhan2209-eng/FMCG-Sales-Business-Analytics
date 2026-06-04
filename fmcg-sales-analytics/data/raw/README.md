# data/raw/

Place your original Kaggle CSV files here. Do **not** modify them.

## Expected Files

| File | Description |
|---|---|
| `products.csv` | SKU master — product ID, name, brand, category, MRP, cost |
| `customers.csv` | Customer records — ID, name, segment, region |
| `regions.csv` | Region master — ID, name, zone, state |
| `orders.csv` | Order headers — order ID, customer, date, channel, status |
| `order_items.csv` | Line items — order ID, product, quantity, unit price, discount |
| `deliveries.csv` | Fulfilment log — order ID, expected date, actual date, status |
| `reviews.csv` | Customer reviews — product ID, rating, review text, date |

## Notes

- CSV files are excluded from Git via `.gitignore` to avoid large file issues.
- To share data, upload to Google Drive / Kaggle and link in README.md.
- Column names in CSVs must match the schema defined in `sql/01_schema.sql`.
