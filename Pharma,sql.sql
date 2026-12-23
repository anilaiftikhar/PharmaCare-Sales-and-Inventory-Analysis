									 -- SECTION:1
-- 								     IMPORT & CLEANING
CREATE DATABASE pharma;
USE pharma;
SHOW TABLES;
SELECT * FROM salesdaily;
SELECT
COUNT(*) AS total_rows,
COUNT(*)-COUNT(M01AB) AS NILL_MOA1B ,
SUM(CASE WHEN M01AB IS NULL THEN 0 ELSE 1 END) AS MO1AB_NULLS
FROM salesdaily;

SELECT CONCAT(
    'SELECT COUNT(*) AS total_rows, ',
    GROUP_CONCAT(
        CONCAT('COUNT(*) - COUNT(`', COLUMN_NAME, '`) AS `', COLUMN_NAME, '_NULL`')
        SEPARATOR ', '
    ),
    ' FROM salesdaily;'
) INTO @sql
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'pharma'
  AND TABLE_NAME = 'salesdaily';

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- THIS TABLE HAS 2106 ROWS AND THERE IS NO NULL VALUE
SELECT * FROM saleshourly;

SELECT CONCAT(
    'SELECT COUNT(*) AS total_rows, ',
    GROUP_CONCAT(
        CONCAT('COUNT(*) - COUNT(`', COLUMN_NAME, '`) AS `', COLUMN_NAME, '_NULL`')
        SEPARATOR ', '
    ),
    ' FROM saleshourly;'
) INTO @sql
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'pharma'
  AND TABLE_NAME = 'saleshourly';

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;
-- saleshourly has 298 rows and 0 null values

 SELECT CONCAT(
    'SELECT COUNT(*) AS total_rows, ',
    GROUP_CONCAT(
        CONCAT('COUNT(*) - COUNT(`', COLUMN_NAME, '`) AS `', COLUMN_NAME, '_NULL`')
        SEPARATOR ', '
    ),
    ' FROM salesmonthly;'
) INTO @sql
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'pharma'
  AND TABLE_NAME = 'salesmonthly';

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;
--  zero null values and 70 rows in sales monthly

SELECT CONCAT(
    'SELECT COUNT(*) AS total_rows, ',
    GROUP_CONCAT(
        CONCAT('COUNT(*) - COUNT(`', COLUMN_NAME, '`) AS `', COLUMN_NAME, '_NULL`')
        SEPARATOR ', '
    ),
    ' FROM salesweekly;'
) INTO @sql
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'pharma'
  AND TABLE_NAME = 'salesweekly';

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;
  
--   302 rows and 0 null values in saleswekly

select  * from salesdaily;
select
datum,
count(*) as duplicate_rows
from salesdaily
group by datum
having count(*)>1;
 
 select 
 `Weekday Name`,
 count(*) as duplicate_data
 from salesdaily
 group by `Weekday Name`
 having count(*)>1;
                    
                    
                    
								      --  SECTION:2-- 
									-- UNIVARIATE ANALYSIS-- 
                                      
UPDATE salesdaily 
SET datum = STR_TO_DATE(datum, '%m/%d/%Y');

-- Step 3: Column ki data type ko TEXT se badal kar asli DATE kar dein
ALTER TABLE salesdaily 
MODIFY COLUMN datum DATE;

-- Step 4: Safe update mode wapas on kar dein
SET SQL_SAFE_UPDATES = 1;

select
datum,
YEAR(datum) as saal,
MONTHNAME(datum) as mahina,
DAYNAME(datum) as din
from salesdaily
limit 5;

SELECT * FROM salesdaily;
select * from saleshourly;
select * from salesmonthly;
select * from salesweekly;


SET SQL_SAFE_UPDATES = 0;

UPDATE saleshourly
SET datum = STR_TO_DATE(datum, '%m/%d/%Y %H:%i');

ALTER TABLE saleshourly
MODIFY COLUMN datum DATE;

SET SQL_SAFE_UPDATES = 1;

select 
datum,
YEAR(datum) as saal,
MONTHNAME(datum) as mahina,
DAYNAME(datum) as day
from saleshourly;

 
 

 
 select 
 datum,
 YEAR(datum) AS SAAL,
 MONTHNAME(datum) AS MAHINA,
 DAYNAME(datum) AS DAY
 FROM salesmonthly;
 
 
 
 set sql_safe_updates=0;
 update salesweekly
 set datum= str_to_date(datum, '%m/%d/%Y');
 
 alter table salesweekly
 modify column datum date;
 set sql_safe_updates=1;
  select 
 datum,
 YEAR(datum) AS SAAL,
 MONTHNAME(datum) AS MAHINA,
 DAYNAME(datum) AS DAY
 FROM salesweekly;
 
-- my main question k konsi medicine kb zyada slae hoi? 

-- univariate eda
-- ooper se neecha aate hain phle month, phir week , phir day aur phir hour ko check krte hain.
SELECT
    MONTHNAME(datum) AS mahina,
    AVG(M01AB) AS avg_MAB,
    AVG(M01AE) AS avg_MAE,
    AVG(N02BA) AS avg_NBA,
    AVG(N02BE) AS avg_NBE,
    AVG(N05B) AS avg_N5B,
    AVG(N05C) AS avg_N05C,
    AVG(R03) AS avg_R3,
    AVG(R06) AS avg_R6
FROM salesmonthly
GROUP BY MONTH(datum), MONTHNAME(datum)
ORDER BY MONTH(datum) ;


-- Key Insights from Monthly Average Sales

-- • Top-Selling Category Overall: N02BE (Paracetamol / Fever & Pain Relief) is the highest-performing medicine category across every single month, consistently generating between 610 and 1,276 units on average—far ahead of all other categories.
-- • Clear Winter & Cold-Season Peak: Sales for fever and respiratory medicines (N02BE and R03) spike sharply during autumn and winter (October to March). October (1,276.2) and December (1,223.9) record the highest average demand for N02BE, while R03 (Asthma/Respiratory) peaks in December (251.4).
-- • Summer Dip vs. Allergy Shift: Demand for fever and respiratory drugs drops to its lowest point in mid-summer (June–August, around 610–655 units for N02BE and ~91–96 for R03). However, R06 (Antihistamines/Allergy) rises during spring and early summer (March–June, peaking at 155.0 in March and 141.1 in April).
-- • Steady Year-Round Demand: Pain relief and anxiety medications (M01AB, M01AE, N02BA, N05B) show stable demand throughout the year without extreme seasonal drops, whereas N05C (Sleep/Sedatives) remains the lowest-volume category (~14–22 units/month).

-- Business Recommendation

-- • Inventory Optimization: Increase stock levels for N02BE and R03 by 30–40% ahead of October to prevent stockouts during winter flu season, while scaling up R06 (Allergy) inventory between March and May.
SELECT
    DAYNAME(datum) AS day,
    AVG(M01AB) AS avg_MAB,
    AVG(M01AE) AS avg_MAE,
    AVG(N02BA) AS avg_NBA,
    AVG(N02BE) AS avg_NBE,
    AVG(N05B) AS avg_N5B,
    AVG(N05C) AS avg_N05C,
    AVG(R03) AS avg_R3,
    AVG(R06) AS avg_R6
FROM salesdaily
GROUP BY DAYOFWEEK(datum), DAYNAME(datum)
ORDER BY DAYOFWEEK(datum);

-- Key Insights from Daily Average Sales

-- • Weekend Spike in Pain & Fever Relief: N02BE (Paracetamol) and pain relievers (M01AB, M01AE) record their highest average daily sales on weekends—specifically Sunday (33.39 units for N02BE) and Saturday (5.67 for M01AB and 4.36 for M01AE)—when people stock up on over-the-counter essentials.
-- • Mid-Week Peak for Anxiety & Sleep Medications: Unlike painkillers, N05B (Anxiolytics) and N05C (Sedatives) drop significantly on weekends (5.80 on Sunday vs. 10.13 on Wednesday for N05B; 0.34 on Sunday vs. 0.76 on Friday for N05C), showing stronger prescription-driven demand during the workweek (Monday–Friday).
-- • Consistent Respiratory & Allergy Demand: R03 (Asthma/Respiratory) stays relatively steady across the week (peaking slightly on Monday at 5.95), while R06 (Allergy) sees minor bumps on Saturday (3.27) and Tuesday (3.07).
-- • Lowest Overall Traffic Day: Thursday shows the lowest average volume across pain and fever categories (4.51 for M01AB, 3.63 for M01AE, and 28.17 for N02BE).

-- Business Recommendation

-- • Staffing & Counter Readiness: Ensure fast-moving OTC painkillers (N02BE, M01AB, M01AE) are fully stocked ahead of Saturday and Sunday rushes, while optimizing pharmacist consultation coverage during Monday–Wednesday when prescription anxiety/sleep medications peak.






SELECT
DAYNAME(datum),
 AVG(M01AB) AS avg_MAB,
    AVG(M01AE) AS avg_MAE,
    AVG(N02BA) AS avg_NBA,
    AVG(N02BE) AS avg_NBE,
    AVG(N05B) AS avg_N5B,
    AVG(N05C) AS avg_N05C,
    AVG(R03) AS avg_R3,
    AVG(R06) AS avg_R6
    from salesdaily
group  by dayname(datum)
order by dayname(datum) desc;


-- Key Insights from Daily Average Sales

-- • Saturday Is the #1 Peak Day for Fever & Pain Relief: Saturday records the highest overall average sales for N02BE (Paracetamol at 33.58 units) and M01AB (5.67 units), closely followed by Sunday (33.39 for N02BE and 4.60 for M01AE).
-- • Weekday vs. Weekend Shift in Mental Health & Sleep Meds: N05B (Anxiolytics) peaks mid-week on Wednesday (10.13) and Friday (9.90), while N05C (Sedatives) peaks on Friday (0.76)—both dropping sharply on Sunday (5.80 and 0.34).
-- • Steady Respiratory & Allergy Categories: R03 (Asthma/Respiratory) stays consistent all week with a slight Monday bump (5.95), whereas R06 (Allergy) peaks on Saturday (3.27).
-- • Slowest Mid-Week Day: Thursday records the lowest average sales across pain and fever categories (28.17 for N02BE, 4.51 for M01AB, and 3.63 for M01AE).

-- Business Recommendation

-- • Weekend Stocking & Staffing: Pre-stock high-demand over-the-counter pain and fever medications (N02BE, M01AB, M01AE) every Friday afternoon to handle the Saturday–Sunday surge, while keeping full pharmacist availability on Mondays and
--  Wednesdays for prescription refills.

SELECT
    Hour AS ghanta,
    AVG(M01AB) AS avg_MAB,
    AVG(M01AE) AS avg_MAE,
    AVG(N02BA) AS avg_NBA,
    AVG(N02BE) AS avg_NBE,
    AVG(N05B) AS avg_N5B,
    AVG(N05C) AS avg_N05C,
    AVG(R03) AS avg_R3,
    AVG(R06) AS avg_R6
FROM saleshourly
GROUP BY Hour
ORDER BY avg_NBE DESC;

-- Key Insights from Hourly Average Sales

-- • Peak Rush Window (10:00 AM – 2:00 PM): Pharmacy foot traffic and sales peak sharply during late morning and midday, with 1:00 PM (Hour 13) recording the highest overall -- demand across core categories (5.08 units/hr for N02BE, 1.08 for N02BA, 0.69 for M01AB, and 0.38 for R06), closely followed by 12:00 PM (Hour 12) and 11:00 AM (Hour 11).
-- • Midday Peak for Prescription & Respiratory Meds: N05B (Anxiolytics) and R03 (Asthma/Respiratory) peak right at noon (12:00 PM, averaging 1.85 and 1.08 units/hr respectively), aligning with morning doctor/clinic visit hours.
-- • Secondary Evening Surge (7:00 PM – 8:00 PM): After a mid-afternoon dip around 3:00 PM (Hour 15), over-the-counter fever relief (N02BE) sees a second wave in the evening at 7:00 PM (Hour 19 at 3.00 units/hr) and 8:00 PM (Hour 20 at 2.17 units/hr) when people return from work.
-- • Store Operating Hours Pattern (8:00 AM – 8:00 PM): Active sales begin at 8:00 AM (Hour 8) and taper off sharply after 8:00 PM (Hour 20), with near-zero transactions between 9:00 PM (Hour 21) and 7:00 AM (Hour 7), confirming standard daytime pharmacy operating hours.

-- Business Recommendation

-- • Shift Scheduling & Counter Coverage: Schedule maximum pharmacist and cashier staffing between 10:00 AM and 2:00 PM (and a secondary evening shift from 7:00 PM to 8:00 PM) to reduce checkout wait times, while assigning inventory restocking and administrative tasks to the quieter 3:00 PM – 5:00 PM window.



                                       -- SECTION:3
                                   -- BIVARIATE ANALYSIS-- 
					
SELECT 
    YEAR(datum) AS saal,
    ROUND(AVG(M01AB + M01AE + N02BA + N02BE + N05B + N05C + R03 + R06), 2) AS avg_monthly_sales,
    ROUND(SUM(M01AB + M01AE + N02BA + N02BE + N05B + N05C + R03 + R06), 2) AS total_yearly_sales
FROM salesmonthly
GROUP BY YEAR(datum)
ORDER BY saal DESC;

-- Key Insights from Yearly Performance

-- • Peak Growth Cycle (2014–2016): Overall pharmacy demand grew steadily from 2014 (21,385.50 total; 1,782.12/month) to 2015 (22,891.48 total; 1,907.62/month), reaching an all-time peak in 2016 (25,517.70 total; 2,126.48/month)—a +19.3% increase over 2014.
-- • Sharp Anomaly / Drop in 2017: In 2017, total annual sales dropped by -35.3% to 16,505.95 (averaging just 1,375.50/month), indicating either a major supply disruption, store renovation/closure period, or missing POS records during that year before rebounding strongly in 2018 (23,034.06 total; 1,919.51/month).
-- • 2019 Partial-Year Data Caveat: While 2019 shows a lower total volume (17,251.08), its average monthly sales (1,725.11/month) confirm that the dataset covers only 10 months (January–October 2019)—meaning the store maintained steady monthly performance comparable to 2014–2018 rather than experiencing a true collapse.

-- Business Recommendation

-- • Data Reporting & Forecasting: Always evaluate Average Monthly Sales alongside annual totals when comparing incomplete fiscal years like 2019, and audit 2017 monthly logs to isolate whether the dip was caused by missing system entries or a specific drug shortage.

SELECT
    MONTHNAME(datum) AS mahina,
    ROUND(SUM(M01AB + M01AE + N02BA + N02BE + N05B + N05C + R03 + R06), 2) AS TOTAL_SALES
FROM salesmonthly
GROUP BY MONTH(datum), MONTHNAME(datum)
ORDER BY MONTH(datum);

WITH category_sales AS (
    SELECT 'M01AB' AS category, ROUND(SUM(M01AB), 2) AS total_sales FROM salesmonthly
    UNION ALL
    SELECT 'M01AE', ROUND(SUM(M01AE), 2) FROM salesmonthly
    UNION ALL
    SELECT 'N02BA', ROUND(SUM(N02BA), 2) FROM salesmonthly
    UNION ALL
    SELECT 'N02BE', ROUND(SUM(N02BE), 2) FROM salesmonthly
    UNION ALL
    SELECT 'N05B', ROUND(SUM(N05B), 2) FROM salesmonthly
    UNION ALL
    SELECT 'N05C', ROUND(SUM(N05C), 2) FROM salesmonthly
    UNION ALL
    SELECT 'R03', ROUND(SUM(R03), 2) FROM salesmonthly
    UNION ALL
    SELECT 'R06', ROUND(SUM(R06), 2) FROM salesmonthly
),
abc_calc AS (
    SELECT 
        category,
        total_sales,
        ROUND((total_sales / SUM(total_sales) OVER ()) * 100, 2) AS share_pct,
        ROUND(SUM(total_sales) OVER (ORDER BY total_sales DESC) / SUM(total_sales) OVER () * 100, 2) AS cumulative_pct
    FROM category_sales
)
SELECT 
    category,
    total_sales,
    share_pct,
    cumulative_pct,
    CASE 
        WHEN cumulative_pct <= 80 THEN 'Class A (High Priority)'
        WHEN cumulative_pct <= 95 THEN 'Class B (Medium Priority)'
        ELSE 'Class C (Low Volume)'
    END AS abc_category
FROM abc_calc
ORDER BY total_sales DESC;


-- 1. Executive Summary

-- Applying the Pareto Principle (80/20 Rule) across all 8 pharmaceutical categories reveals a heavily concentrated sales distribution: just 3 out of 8 categories (Class A) drive 73.12% of total store volume, with a single category (N02BE) accounting for nearly half of all unit sales.

-- 2. Tier-by-Tier Business Breakdown

-- • Class A — High Priority (73.12% Cumulative Share):
-- 	• N02BE (Paracetamol/Fever Relief — 49.36% share | 62,477.95 units): Nearly 1 out of every 2 units sold in the pharmacy comes from N02BE alone. Any stockout in this category directly threatens half of the store's core customer demand.
-- 	• N05B (Anxiolytics — 14.49% | 18,348.30 units) & R03 (Respiratory/Asthma — 9.27% | 11,737.25 units): Together with N02BE, these three core categories generate 73.12% of total volume and require strict automated reorder points and zero-stockout policies.
-- • Class B — Medium Priority (21.10% Combined Share | 73.12% to 94.22% Cumulative):
-- 	• M01AB (8.29%), M01AE (6.44%), and N02BA (6.36%): These three anti-inflammatory and pain-relief categories deliver steady, predictable middle-tier demand (~8,050 to 10,500 units each). They do not require aggressive overstocking like Class A, but should follow regular bi-weekly replenishment cycles.
-- • Class C — Low Volume / Long Tail (5.78% Combined Share | 94.22% to 100% Cumulative):
-- 	• R06 (Allergy/Antihistamines — 4.79% | 6,066.38 units) & N05C (Sedatives — 0.99% | 1,249.00 units): Together, these bottom two categories represent less than 6% of total store volume, with N05C contributing under 1%.

-- 3. Strategic Inventory & Procurement Recommendations

-- 1. Protect Class A Availability (Zero-Stockout Rule): Dedicate prime shelf space and maintain higher safety stock buffers for N02BE, N05B, and R03, as they drive over 73% of store volume.
-- 2. Optimize Working Capital on Class C: Avoid tying up cash in bulk orders for N05C (0.99% share)—order it on a lean, just-in-time basis, while scaling R06 (4.79%) inventory only during its spring allergy peak (March–May).
-- 3. Supplier Negotiation Leverage: Use N02BE's 49.36% volume dominance to negotiate bulk purchase discounts or better payment terms with distributors, directly improving overall pharmacy profit margins.


-- Hint: salesdaily mein WHERE M01AB = 0 ya WHERE R03 = 0 laga kar count karein ke saal
--  mein kitne din aise thay jab kisi medicine ki bilkul 0 sale hui.

select
`Weekday Name` AS din,
COUNT(*) AS zero_sales_day
from salesdaily
where M01AB =0
group by `Weekday Name`
order by zero_sales_day;

SELECT 
    DAYNAME(datum) AS din,
    SUM(CASE WHEN M01AB = 0 THEN 1 ELSE 0 END) AS zero_M01AB,
    SUM(CASE WHEN M01AE = 0 THEN 1 ELSE 0 END) AS zero_M01AE,
    SUM(CASE WHEN N02BA = 0 THEN 1 ELSE 0 END) AS zero_N02BA,
    SUM(CASE WHEN N02BE = 0 THEN 1 ELSE 0 END) AS zero_N02BE,
    SUM(CASE WHEN N05B = 0 THEN 1 ELSE 0 END) AS zero_N05B,
    SUM(CASE WHEN N05C = 0 THEN 1 ELSE 0 END) AS zero_N05C,
    SUM(CASE WHEN R03 = 0 THEN 1 ELSE 0 END) AS zero_R03,
    SUM(CASE WHEN R06 = 0 THEN 1 ELSE 0 END) AS zero_R06
FROM salesdaily
GROUP BY DAYOFWEEK(datum), DAYNAME(datum)
ORDER BY DAYOFWEEK(datum);

-- Key Insights from Zero-Sale Day Frequency

-- • High Shelf Reliability for Core OTC Drugs (N02BE & M01AE): N02BE (Paracetamol) recorded only 26 zero-sale days across the entire 6-year dataset (~98.8% active sales days), followed closely by M01AE (36 zero-sale days). Because these are daily essentials, any zero-sale day (especially on weekdays) signals an actual stockout event or store holiday rather than lack of demand.
-- • Slow-Moving Inventory Confirmation (N05C): N05C (Sedatives) recorded 1,434 zero-sale days (averaging 188–237 zero days per weekday, or ~68% of all operating days). This confirms that N05C is a low-frequency, niche prescription item where bulk stocking risks product expiration.
-- • Thursday & Sunday Stockout Bottlenecks: Zero-sale occurrences spike consistently on Sunday (17 for N02BA, 13 for M01AB, 13 for N05B, 83 for R03) and Thursday (15 for N02BA, 12 for M01AB, 52 for R06). In contrast, Friday shows the lowest zero-sale counts across almost all categories (2 for N02BE, M01AB, and N05B), indicating that Friday replenishment deliveries restore shelf availability right before the weekend rush.
-- • Seasonal Dormancy in Respiratory Meds (R03): Despite being a Class A category by total volume, R03 experienced 485 zero-sale days, driven by sharp off-season dormancy during warmer summer months.

-- Business Recommendations

-- 1. Shift Replenishment to Wednesday Evening: Since zero-sale days spike every Thursday just before Friday restocks, moving supplier deliveries forward by 24–48 hours will prevent mid-week stockouts on fast-moving pain relievers (M01AB, N02BA).
-- 2. Adopt Just-in-Time Ordering for N05C: Reduce baseline shelf inventory for N05C and order on-demand to minimize capital lockup and expiry waste.
-- 3. Audit Sunday Store Operations: Verify whether Sunday zero-sale spikes stem from shorter operating hours or unreplenished Saturday evening stockouts.



USE pharma;

CREATE TABLE medicine_categories (
    drug_code VARCHAR(10) PRIMARY KEY,
    medicine_name VARCHAR(100),
    therapeutic_group VARCHAR(100)
);

INSERT INTO medicine_categories VALUES
('M01AB', 'Diclofenac / Acetic Acid', 'Pain & Inflammation'),
('M01AE', 'Ibuprofen / Propionic Acid', 'Pain & Fever Relief'),
('N02BA', 'Aspirin / Salicylic Acid', 'Pain & Heart Care'),
('N02BE', 'Paracetamol / Anilides', 'Fever & Headache Relief'),
('N05B', 'Diazepam / Anxiolytics', 'Mental Health & Anxiety'),
('N05C', 'Zolpidem / Hypnotics', 'Sleep Disorders'),
('R03', 'Salbutamol / Inhalers', 'Respiratory & Asthma'),
('R06', 'Cetirizine / Antihistamines', 'Allergy & Cold Relief');



WITH unpivoted_sales AS (
    SELECT datum, 'M01AB' AS drug_code, M01AB AS units_sold FROM salesdaily
    UNION ALL
    SELECT datum, 'M01AE', M01AE FROM salesdaily
    UNION ALL
    SELECT datum, 'N02BA', N02BA FROM salesdaily
    UNION ALL
    SELECT datum, 'N02BE', N02BE FROM salesdaily
    UNION ALL
    SELECT datum, 'N05B', N05B FROM salesdaily
    UNION ALL
    SELECT datum, 'N05C', N05C FROM salesdaily
    UNION ALL
    SELECT datum, 'R03', R03 FROM salesdaily
    UNION ALL
    SELECT datum, 'R06', R06 FROM salesdaily
)
SELECT 
    m.drug_code,
    m.medicine_name,
    m.therapeutic_group,
    ROUND(SUM(u.units_sold), 2) AS total_units_sold,
    ROUND(AVG(u.units_sold), 2) AS avg_daily_units
FROM unpivoted_sales u
INNER JOIN medicine_categories m 
    ON u.drug_code = m.drug_code
GROUP BY m.drug_code, m.medicine_name, m.therapeutic_group
ORDER BY total_units_sold DESC;

-- Key Insights from Normalized Product & Sales Data

-- • Core Revenue & Volume Anchor (Fever & Headache Relief): Joining daily transaction records with therapeutic product metadata confirms that Paracetamol / Anilides (N02BE) leads overall store volume with 63,005.40 total units sold (29.92 units/day)—more than 3.3x the volume of the second-highest category.
-- • Strong Prescription & Chronic Care Pillars: Diazepam / Anxiolytics (N05B) ranks second (18,651.00 units | 8.86/day), followed by Salbutamol / Inhalers (R03) in third (11,611.00 units | 5.51/day), highlighting steady demand in mental health and respiratory care.
-- • Combined Pain-Management Footprint: While individual anti-inflammatory drugs sit in the middle tier—Diclofenac (M01AB: 10,483 units | 4.98/day), Ibuprofen (M01AE: 8,204.62 units | 3.90/day), and Aspirin (N02BA: 8,172.21 units | 3.88/day)—combining these three pain-relief categories generates 26,859.83 total units, making pain management the second-largest therapeutic cluster overall.
-- • Niche & Seasonal Tail: Cetirizine / Antihistamines (R06) accounts for 6,113.00 units (2.90/day) driven by spring allergy spikes, whereas Zolpidem / Hypnotics (N05C) records just 1,250.00 units (0.59/day) as a strictly controlled, low-turnover sleep medication.

-- Business Recommendation

-- • Therapeutic Shelf & Bundling Strategy: Group Pain & Fever Relief (N02BE, M01AB, M01AE, N02BA) into a high-visibility front-counter OTC zone (representing over 89,865 combined units), while keeping Sleep Disorders (N05C) on low-volume automated reorder thresholds.
USE pharma;

CREATE VIEW vw_pharma_powerbi AS
SELECT datum, 'M01AB' AS drug_code, M01AB AS units_sold FROM salesdaily
UNION ALL
SELECT datum, 'M01AE', M01AE FROM salesdaily
UNION ALL
SELECT datum, 'N02BA', N02BA FROM salesdaily
UNION ALL
SELECT datum, 'N02BE', N02BE FROM salesdaily
UNION ALL
SELECT datum, 'N05B', N05B FROM salesdaily
UNION ALL
SELECT datum, 'N05C', N05C FROM salesdaily
UNION ALL
SELECT datum, 'R03', R03 FROM salesdaily
UNION ALL
SELECT datum, 'R06', R06 FROM salesdaily;
									--  SECTION:3
								    --  ANALYSIS
overall analysis

-- 1. Project Overview

-- This analysis examines historical Point-of-Sale (POS) pharmaceutical data across monthly, weekly, daily, and hourly granularities to uncover product demand drivers, seasonal shifts, and peak customer traffic windows for inventory and staffing optimization.

-- 2. Core Findings Across All Timeframes

-- • Dominant Revenue & Volume Driver (Overall Product Mix):
-- 	• N02BE (Paracetamol / Fever & Pain Relief) is the undisputed top-selling category across every timeframe, outperforming all other drug classes by a wide margin (averaging 610–1,276 units/month and 28–33.6 units/day).
-- 	• N05B (Anxiolytics) and R03 (Asthma/Respiratory) form the second tier of consistent demand, whereas N05C (Sedatives) remains the lowest-volume category across the board.
-- • Monthly & Seasonal Trends (salesmonthly):
-- 	• Autumn/Winter Viral Surge (Oct–Mar): Fever and respiratory categories (N02BE and R03) peak sharply during colder months—led by October (1,276.2 avg) and December (1,223.9 avg) for N02BE, with October 2014 hitting a historic spike of 1,856.8 units.
-- 	• Spring Allergy Shift (Mar–May): While fever drugs dip in warmer months (lowest in July at 610.3), R06 (Antihistamines/Allergies) counter-cycles by peaking in March (155.0 avg) and April (141.1 avg).
-- 	• Structural Prescription Shift: N05B (Anxiety meds) dropped nearly 50% between late 2014 (~470–492 units/month) and 2015 (~192–265 units/month), highlighting the importance of tracking year-over-year baseline changes.
-- • Weekly & Day-of-Week Behavior (salesweekly & salesdaily):
-- 	• Weekend OTC Rush: Over-the-counter pain and fever relief peak on weekends—specifically Saturday (33.58 units/day for N02BE, 5.67 for M01AB) and Sunday (33.39 for N02BE, 4.60 for M01AE)—as households stock up on essentials.
-- 	• Weekday Prescription Pattern: In contrast, N05B (Anxiolytics) and N05C (Sedatives) peak mid-week on Wednesday (10.13) and Friday (9.90 and 0.76) and drop by over 40% on Sundays, reflecting weekday clinic visits and prescription refills. Thursday is the quietest overall traffic day.
-- • Hourly Traffic & Store Operations (saleshourly):
-- 	• Primary Midday Rush (10:00 AM – 2:00 PM): Customer demand peaks sharply around lunchtime, led by 1:00 PM (Hour 13 at 5.08 units/hr for N02BE) and 12:00 PM (Hour 12 at 4.38 for N02BE and 1.85 for N05B).
-- 	• Secondary Evening Wave (7:00 PM – 8:00 PM): Following a mid-afternoon lull (3:00 PM), OTC fever/pain purchases rebound at 7:00 PM (3.00 units/hr) as commuters return home, before tapering off after 8:00 PM (store operating window: 8:00 AM – 8:00 PM).

-- 3. Actionable Business Recommendations

-- 1. Seasonal Inventory Pre-Stocking: Increase N02BE and R03 safety stock by 30–40% prior to October to handle autumn/winter flu spikes, and ramp up R06 (Allergy) inventory ahead of March.
-- 2. Weekly Replenishment Cycles: Restock fast-moving OTC painkillers (N02BE, M01AB, M01AE) every Friday afternoon to prevent weekend stockouts.
-- 3. Data-Driven Staff Scheduling: Allocate peak pharmacist and cashier coverage during 10:00 AM – 2:00 PM and 7:00 PM – 8:00 PM, while scheduling inventory audits and back-office restocking during quieter windows (Thursdays and 3:00 PM – 5:00 PM daily).
