-- ============================================================================
-- INTERNATIONAL BREWERIES: PROFIT, BRAND & COUNTRY ANALYTICS (2017–2019)
-- Author: Grace Eneh Ogwuche
-- Database: PostgreSQL (Schema: ib_project)
-- Description: Complete SQL queries answering business questions A1–C3,
--              data validation checks (Q24–Q26), and profit margin KPI (Q27).
-- ============================================================================


-- ============================================================================
-- SETUP
-- ============================================================================

-- Q1 Setup (A2, B1): Create the territories table (Anglophone / Francophone)
SELECT
    countries,
    CASE
        WHEN countries = 'Nigeria' THEN 'Anglophone'
        WHEN countries = 'Ghana' THEN 'Anglophone'
        ELSE 'Francophone'
    END AS territory
INTO territories
FROM
    "ib_project".international_breweries
GROUP BY
    countries
ORDER BY
    territory ASC;

SELECT * FROM territories;


-- ============================================================================
-- SECTION A: PROFIT ANALYSIS
-- ============================================================================

-- Q2 (A1, A4): Profit worth of the breweries by year (three-year baseline)
SELECT
    DISTINCT years,
    SUM(profit) AS profit_worth_of_the_breweries
FROM
    "ib_project".international_breweries
GROUP BY
    years
ORDER BY
    years ASC;


-- Q3 (A1): Total profit across all three years (Anglophone & Francophone inclusive)
SELECT
    SUM(profit) AS total_profit_2017_to_2019
FROM
    "ib_project".international_breweries;


-- Q4 (A2): Total profit between the two territories
SELECT
    t.territory AS territory,
    SUM(i.profit) AS total_profit
FROM
    "ib_project".international_breweries AS i
JOIN
    territories AS t
USING
    (countries)
GROUP BY
    territory
ORDER BY
    total_profit DESC;


-- Q5 (A3): Country with the highest profit in 2019
SELECT
    DISTINCT countries,
    SUM(profit) AS profit_in_2019
FROM
    "ib_project".international_breweries
WHERE
    years = 2019
GROUP BY
    countries
ORDER BY
    profit_in_2019 DESC;


-- Q6 (A4): Year with the highest profit
SELECT
    DISTINCT years,
    SUM(profit) AS total_profit
FROM
    "ib_project".international_breweries
GROUP BY
    years
ORDER BY
    total_profit DESC;


-- Q7 (A5): Month with the least profit across the three years
SELECT
    DISTINCT months,
    SUM(profit) AS total_profit_generated_from_2017_to_2019
FROM
    "ib_project".international_breweries
GROUP BY
    months
ORDER BY
    SUM(profit) ASC;


-- Q8 (A6): Minimum profit in the month of December 2018
SELECT
    MIN(profit) AS minimum_profit_in_december_2018
FROM
    "ib_project".international_breweries
WHERE
    months = 'December' AND years = 2018;


-- Q9 (A7): Profit for each month in 2019
SELECT
    months AS month_2019,
    SUM(profit) AS total_profit_generated
FROM
    "ib_project".international_breweries
WHERE
    years = 2019
GROUP BY
    months
ORDER BY
    SUM(profit) DESC;


-- Q10 (A8): Brand with the highest profit in Senegal
SELECT
    brands,
    SUM(profit) AS total_profit_generated_in_Senegal
FROM
    "ib_project".international_breweries
WHERE
    countries = 'Senegal'
GROUP BY
    brands
ORDER BY
    SUM(profit) DESC;


-- ============================================================================
-- SECTION B: BRAND ANALYSIS
-- ============================================================================

-- Q11 (B1): Top three brands consumed in Francophone countries, last two years (2018–2019)
SELECT
    DISTINCT i.brands AS top_3_brands_francophone_countries,
    SUM(i.quantity) AS quantity_consumed_within_the_last_two_years
FROM
    "ib_project".international_breweries AS i
JOIN
    territories AS t
USING
    (countries)
WHERE
    t.territory = 'Francophone'
    AND i.years IN (2018, 2019)
GROUP BY
    i.brands
ORDER BY
    SUM(i.quantity) DESC
LIMIT 3;


-- Q12 (B2): Top two consumer-choice brands in Ghana
SELECT
    DISTINCT brands AS top_two_consumer_choice_Ghana,
    SUM(quantity) AS quantity_consumed
FROM
    "ib_project".international_breweries
WHERE
    countries = 'Ghana'
GROUP BY
    brands
ORDER BY
    SUM(quantity) DESC
LIMIT 2;


-- Q13 (B3): Details of beer consumed in Nigeria over the three years
SELECT
    DISTINCT *
FROM
    "ib_project".international_breweries
WHERE
    countries = 'Nigeria';


-- Q14 (B3): Nigeria summarised by brand
SELECT
    brands,
    COUNT(*) AS number_of_sales,
    SUM(quantity) AS units_sold,
    SUM(profit) AS total_profit
FROM
    "ib_project".international_breweries
WHERE
    countries = 'Nigeria'
GROUP BY
    brands
ORDER BY
    SUM(quantity) DESC;


-- Q15 (B4): Favourite malt brands in the Anglophone territory (2018–2019)
SELECT
    i.brands AS malt_brand,
    SUM(i.quantity) AS units_sold,
    COUNT(*) AS number_of_sales,
    SUM(i.profit) AS total_profit
FROM
    "ib_project".international_breweries AS i
JOIN
    territories AS t
USING
    (countries)
WHERE
    t.territory = 'Anglophone'
    AND i.years IN (2018, 2019)
    AND i.brands IN ('beta malt', 'grand malt')
GROUP BY
    i.brands
ORDER BY
    SUM(i.quantity) DESC;


-- Q16 (B5): Brands that sold the highest in Nigeria in 2019
SELECT
    brands,
    SUM(quantity) AS units_sold,
    COUNT(*) AS number_of_sales,
    SUM(profit) AS total_profit
FROM
    "ib_project".international_breweries
WHERE
    countries = 'Nigeria'
    AND years = 2019
GROUP BY
    brands
ORDER BY
    SUM(quantity) DESC;


-- Q17 (B6): Favourite brands in the South-South region of Nigeria
SELECT
    brands,
    SUM(quantity) AS units_sold,
    COUNT(*) AS number_of_sales,
    SUM(profit) AS total_profit
FROM
    "ib_project".international_breweries
WHERE
    countries = 'Nigeria'
    AND region = 'southsouth'
GROUP BY
    brands
ORDER BY
    SUM(quantity) DESC;


-- Q18 (B7): Level of beer consumption in Nigeria
SELECT
    SUM(CASE WHEN countries = 'Nigeria' THEN quantity END) AS nigeria_units,
    SUM(quantity) AS all_countries_units,
    ROUND(100.0 * SUM(CASE WHEN countries = 'Nigeria' THEN quantity END) / SUM(quantity), 1) AS nigeria_share_pct
FROM
    "ib_project".international_breweries;


-- Q19 (B8): Budweiser consumption by region of Nigeria (2017–2019)
SELECT
    region,
    SUM(quantity) AS budweiser_units,
    COUNT(*) AS number_of_sales
FROM
    "ib_project".international_breweries
WHERE
    countries = 'Nigeria'
    AND brands = 'budweiser'
GROUP BY
    region
ORDER BY
    SUM(quantity) DESC;


-- Q20 (B9): Budweiser consumption by region of Nigeria in 2019
SELECT
    region,
    SUM(quantity) AS budweiser_units_2019,
    COUNT(*) AS number_of_sales
FROM
    "ib_project".international_breweries
WHERE
    countries = 'Nigeria'
    AND brands = 'budweiser'
    AND years = 2019
GROUP BY
    region
ORDER BY
    SUM(quantity) DESC;


-- ============================================================================
-- SECTION C: COUNTRIES ANALYSIS
-- ============================================================================

-- Q21 (C1): Country with the highest beer consumption (2017–2019)
SELECT
    countries,
    SUM(quantity) AS units_sold,
    ROUND(100.0 * SUM(quantity) / (SELECT SUM(quantity) FROM "ib_project".international_breweries), 1) AS share_of_units_pct
FROM
    "ib_project".international_breweries
GROUP BY
    countries
ORDER BY
    SUM(quantity) DESC;


-- Q22 (C2): Highest Budweiser salesperson in Senegal
SELECT
    sales_rep,
    SUM(quantity) AS units_sold,
    COUNT(*) AS number_of_sales,
    SUM(profit) AS total_profit
FROM
    "ib_project".international_breweries
WHERE
    countries = 'Senegal'
    AND brands = 'budweiser'
GROUP BY
    sales_rep
ORDER BY
    SUM(profit) DESC;


-- Q23 (C3): Country with the highest profit in the fourth quarter of 2019
SELECT
    countries,
    SUM(profit) AS q4_2019_profit
FROM
    "ib_project".international_breweries
WHERE
    years = 2019
    AND months IN ('October', 'November', 'December')
GROUP BY
    countries
ORDER BY
    SUM(profit) DESC;


-- ============================================================================
-- DATA VALIDATION & OPERATING METRIC
-- ============================================================================

-- Q24 Validation: Row count, missing values, and duplicate checks
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT sales_id) AS distinct_sales_ids,
    SUM(
        CASE
            WHEN sales_rep IS NULL OR brands IS NULL OR countries IS NULL
              OR region IS NULL OR months IS NULL OR years IS NULL
              OR quantity IS NULL OR profit IS NULL
            THEN 1 ELSE 0
        END
    ) AS rows_with_missing_values
FROM
    "ib_project".international_breweries;


-- Q25 Validation: Reconcile cost, unit price, plant cost, quantity, and profit
SELECT
    SUM(CASE WHEN cost = plant_cost * quantity THEN 1 ELSE 0 END) AS cost_equals_plant_cost_x_qty,
    SUM(CASE WHEN cost = unit_price * quantity THEN 1 ELSE 0 END) AS cost_equals_unit_price_x_qty,
    SUM(CASE WHEN profit = (unit_price - plant_cost) * quantity THEN 1 ELSE 0 END) AS profit_equals_margin_x_qty
FROM
    "ib_project".international_breweries;


-- Q26 Validation: Region label distribution across countries
SELECT
    region,
    SUM(CASE WHEN countries = 'Benin' THEN 1 ELSE 0 END) AS benin,
    SUM(CASE WHEN countries = 'Ghana' THEN 1 ELSE 0 END) AS ghana,
    SUM(CASE WHEN countries = 'Nigeria' THEN 1 ELSE 0 END) AS nigeria,
    SUM(CASE WHEN countries = 'Senegal' THEN 1 ELSE 0 END) AS senegal,
    SUM(CASE WHEN countries = 'Togo' THEN 1 ELSE 0 END) AS togo
FROM
    "ib_project".international_breweries
GROUP BY
    region
ORDER BY
    region;


-- Q27 Metric: Profit margin (%) by country (sales value = cost column)
SELECT
    countries,
    SUM(profit) AS total_profit,
    SUM(cost) AS sales_value,
    ROUND(100.0 * SUM(profit) / SUM(cost), 2) AS profit_margin_pct
FROM
"ib_project".international_breweries
GROUP BY
countries
ORDER BY
profit_margin_pct DESC;
