-- Purpose:
-- Measure SLA delay performance for each carrier.

-- Business Impact:
-- Identifies underperforming carriers.
-- Helps management evaluate whether to renegotiate contracts
-- or shift volume toward more reliable providers.

USE transport_efficiency_analysis;

SELECT 
	c.carrier_name AS carrier_name,
    SUM(delay_flag) AS delayed_shipments,
    COUNT(*) AS total_shipments,
    ROUND(
		SUM(delay_flag) / COUNT(*) * 100,
    2) AS delay_percentage,
    ROUND(
		SUM(delay_flag) / (SELECT SUM(delay_flag) FROM shipments) * 100,
    2) AS contribution_to_total_delays
    
FROM shipments s
JOIN carriers c
	USING (carrier_id)
GROUP BY carrier_name
ORDER BY delay_percentage DESC;