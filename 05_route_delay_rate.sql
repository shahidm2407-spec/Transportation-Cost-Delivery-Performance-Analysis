-- Purpose:
-- Analyze SLA delay performance across transportation routes.

-- Business Impact:
-- Identifies problematic routes that may require operational review,
-- alternative routing strategies, or carrier reassignment.
-- Helps determine whether delays are route-driven or carrier-driven.


USE transport_efficiency_analysis;

SELECT 
	r.route_name AS route_name,
    SUM(s.delay_flag) AS delayed_shipments,
    COUNT(*) AS total_shipments,
    ROUND(
		SUM(s.delay_flag) / COUNT(*) * 100,
    2) AS delay_percentage,
    ROUND(
		SUM(s.delay_flag) / (SELECT SUM(delay_flag) FROM shipments) * 100,
    2) AS contribution_to_total_delays
FROM shipments s
JOIN routes r
	USING (route_id)
GROUP BY route_name
ORDER BY delay_percentage DESC;