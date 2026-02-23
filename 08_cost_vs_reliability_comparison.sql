-- Purpose:
-- Compare transportation cost efficiency (cost per km) and SLA reliability
-- (delay percentage) across carriers.

-- Business Impact:
-- Enables evaluation of the cost–reliability tradeoff in carrier selection.
-- Identifies whether lower-cost carriers are associated with higher delay rates.
-- Supports strategic decisions such as shipment volume reallocation,
-- contract renegotiation, or performance-based carrier incentives.

USE transport_efficiency_analysis;

SELECT 
	c.carrier_name AS carrier_name,
    ROUND(SUM(total_cost) / SUM(distance_km), 2) AS avg_cost_per_km,
    ROUND(SUM(delay_flag) / COUNT(*) * 100, 2) AS delay_percentage
FROM shipments s
JOIN carriers c
	USING (carrier_id)
GROUP BY carrier_name
ORDER BY delay_percentage;