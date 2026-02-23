-- Purpose:
-- Identify routes with the highest transportation expenditure
-- by analyzing average and total shipment costs.

-- Business Impact:
-- Highlights high-cost routes that may require pricing review,
-- operational optimization, or carrier renegotiation.
-- Helps prioritize cost-reduction initiatives on routes
-- contributing most to total logistics spend.

USE transport_efficiency_analysis;

SELECT 
	r.route_name AS route_name,
    ROUND(AVG(total_cost), 2) AS avg_cost,
    ROUND(SUM(total_cost), 2) AS total_cost
FROM shipments s
JOIN routes r
	USING (route_id)
GROUP BY route_name
ORDER BY total_cost DESC;