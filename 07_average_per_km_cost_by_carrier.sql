-- Purpose:
-- Measure average transportation cost efficiency per carrier (cost per km).

-- Business Impact:
-- Enables fair comparison of carriers independent of route distance.
-- Supports strategic decisions on cost-efficient carrier allocation.

USE transport_efficiency_analysis;

SELECT 
	c.carrier_name AS carrier_name,
    ROUND(SUM(total_cost) / SUM(distance_km), 2) AS avg_cost_per_km
FROM shipments s
JOIN carriers c
	USING (carrier_id)
GROUP BY carrier_name
ORDER BY avg_cost_per_km DESC;