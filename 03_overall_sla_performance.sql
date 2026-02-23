-- Purpose:
-- Calculate overall SLA delay percentage across all shipments.

-- Business Impact:
-- Helps management evaluate overall delivery reliability.
-- A 23.34% delay rate indicates nearly 1 in 4 shipments miss SLA,
-- which may impact customer satisfaction and contract penalties.

USE transport_efficiency_analysis;

SELECT 
	SUM(delay_flag) AS delayed_shipments,
    COUNT(*) AS total_shipments,
    ROUND(
		SUM(delay_flag) / COUNT(*) * 100, 
    2) AS delay_percentage
FROM shipments;