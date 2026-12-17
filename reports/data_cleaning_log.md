# Data Cleaning and Validation Log

## Dataset
UCI Online Retail II — December 2009 to December 2011.

## Initial Dataset
- Total records: 1,067,371
- Original columns: 8
- Sheets combined: Year 2009–2010 and Year 2010–2011

## Cleaning Operations
1. Combined both Excel sheets.
2. Removed exact duplicate rows.
3. Excluded transactions with missing Customer IDs from customer-level analysis.
4. Excluded cancelled invoices identified by invoice numbers beginning with C.
5. Excluded transactions with non-positive quantities or prices.
6. Converted Customer ID to integer and InvoiceDate to datetime.
7. Created Revenue = Quantity × Price.

## Final Customer-Analysis Dataset
- Cleaned Records: 779,425
- Missed Records: 287,946
- Unique customers: 5,878
- Unique invoices: 36,969
- Countries: 41
- Missing values: 0
- Remaining exact duplicates: 0

## Data Quality Investigation
- Investigated extreme quantities and retained them as potentially legitimate bulk purchases.
- Identified high manual and postage charges.
- Manual and postage transaction lines: 2,484.
- Manual and postage revenue: £276,425.71 (1.59% of recorded revenue).
- Created a separate product-only dataset excluding M and POST stock codes.
- No invoices were associated with multiple customers.
- 13 customers were associated with multiple countries; retained.

## Analytical Limitations
- Transactions without Customer IDs are excluded from customer-level analysis.
- Returns and cancelled invoices were excluded from positive-sales analysis.
- Revenue represents positive transaction-line sales, not net revenue after returns.
- Dataset covers 2009–2011 and is not current market data.

## Cleaning Outcome
The customer-analysis dataset is ready for subsequent analysis, subject to the documented assumptions and limitations.