-- Purpose:
-- Quantify total fuel surcharge cost and its contribution
-- to overall transportation expenditure.

-- Business Impact:
-- Measures fuel price exposure within total logistics costs.
-- Helps management assess sensitivity to fuel fluctuations
-- and evaluate opportunities for fuel optimization or hedging strategies.

USE transport_efficiency_analysis;

SELECT
	ROUND(SUM(fuel_surcharge), 2) AS total_fuel_cost,
    ROUND(SUM(fuel_surcharge) / SUM(total_cost) * 100, 2) AS fuel_percentage_of_total
FROM shipments;