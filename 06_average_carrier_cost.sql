-- Purpose:
-- Calculate average shipment cost per carrier.

-- Business Impact:
-- Helps determine whether lower cost carriers are associated 
-- with higher delay rates, supporting cost vs reliability tradeoff analysis.


USE transport_efficiency_analysis;

SELECT 
	c.carrier_name AS carrier_name,
    ROUND(AVG(s.total_cost), 2) AS average_cost
FROM shipments s
JOIN carriers c
	USING (carrier_id)
GROUP BY carrier_name
ORDER BY average_cost DESC;