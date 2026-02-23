-- 		** Inserting Data Into The Tables **


-- Selecting the database to write queries against
USE transport_efficiency_analysis;

-- Inserting 6 records into the routes table
INSERT INTO routes (
		route_name,
        min_distance_km,
        max_distance_km
	)
VALUES ('North Corridor', 300, 800), 
	   ('South Corridor', 100, 400),
       ('East Industrial', 800, 1500),
       ('West Commercial', 500, 1100),
	   ('Central Express', 50, 250),
       ('Metro Direct', 20, 150);
       
-- Inserting 4 records into the carriers table
INSERT INTO carriers (
		carrier_name,
        rate_per_km,
        weight_factor,
        reliability_category
	)
VALUES ('Alpha Logistics', 8.00, 2.00, 'High'),
	   ('Beta Transport', 7.20, 1.80, 'Medium'),
       ('Gamma Freight', 6.00, 1.50, 'Low'),
       ('Delta Movers', 7.60, 1.90, 'Medium-High');
       
-- I have inserted records into the shipments table using the import wizard