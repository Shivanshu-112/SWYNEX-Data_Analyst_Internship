# Cafe Sales Data Cleaning (Excel)

Cleaning a messy cafe sales dataset using Microsoft Excel.

## Files
- data/raw/messy_cafe_sales.csv - original dirty data (533 rows)
- data/cleaned/cleaned_cafe_sales.xlsx - cleaned data

## Problems Fixed
- Missing values (NA, N/A, UNKNOWN, null, blanks)
- Duplicate records
- Wrong data types (text in Quantity, Price, Total, Date)
- Inconsistent values (coffee, COFFEE, In Store, IN-STORE, etc.)
- Mixed date formats

## Steps Done in Excel
1. Trimmed spaces using TRIM and CLEAN
2. Replaced placeholders with blanks using Find & Replace
3. Standardized text using PROPER and Find & Replace
4. Converted text to numbers using VALUE and Text to Columns
5. Converted all dates to yyyy-mm-dd format
6. Removed duplicates using Data > Remove Duplicates
7. Recalculated Total_Spent = Quantity x Price_Per_Unit

## Author
Your Name - https://github.com/your-username
