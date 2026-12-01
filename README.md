# World Layoffs: SQL Data Cleaning & EDA

A MySQL project cleaning and exploring a global layoffs dataset.

## Project files

- `data_cleaning.sql` — identifies duplicates, standardizes values, handles missing data, and converts dates.
- `eda.sql` — explores layoffs by year, country, month, and company, including rolling totals and company rankings.

## Highlight

2022 had the highest yearly total in my results, with **161,711 layoffs**. The yearly summary excludes records with missing dates.

## Run the project

Load the dataset into MySQL, then run `data_cleaning.sql` followed by `eda.sql`. The scripts expect the source table to be named `sql_project1`.

**Tools:** MySQL, MySQL Workbench  
**Note:** The dataset is not included in this repository.
