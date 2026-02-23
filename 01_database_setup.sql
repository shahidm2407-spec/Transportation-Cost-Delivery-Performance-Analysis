-- 		** Creating the Database **

-- If any database with the same name exists, we drop it first
DROP DATABASE IF EXISTS transport_efficiency_analysis;
CREATE DATABASE transport_efficiency_analysis;

-- Selecting the database to write queries against
USE transport_efficiency_analysis;


-- 		** Creating the Tables **

-- Creating the routes table with 4 columns
CREATE TABLE routes (
		route_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
        route_name VARCHAR(50) NOT NULL UNIQUE,
        min_distance_km INT NOT NULL,
        max_distance_km INT NOT NULL
	);
    
-- Creating the carriers table with 5 columns
CREATE TABLE carriers (
		carrier_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
        carrier_name VARCHAR(50) NOT NULL UNIQUE,
        rate_per_km DECIMAL(6, 2) NOT NULL,
        weight_factor DECIMAL(6, 2) NOT NULL,
        reliability_category VARCHAR(20) NOT NULL
	);
    
-- Creating the shipments table with 9 columns
CREATE TABLE shipments (
		shipment_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
        route_id INT NOT NULL,
        carrier_id INT NOT NULL,
        distance_km INT NOT NULL,
        shipment_weight DECIMAL(6, 2) NOT NULL,
        base_cost DECIMAL(10, 2) NOT NULL,
        fuel_surcharge DECIMAL(10, 2) NOT NULL,
        total_cost DECIMAL(10, 2) NOT NULL,
        promised_time_hours DECIMAL(6, 2) NOT NULL,
        actual_time_hours DECIMAL(6, 2) NOT NULL,
        delay_flag TINYINT NOT NULL DEFAULT 0,
        
        FOREIGN KEY (route_id) REFERENCES routes(route_id) ON DELETE RESTRICT ON UPDATE CASCADE,
        FOREIGN KEY (carrier_id) REFERENCES carriers(carrier_id) ON DELETE RESTRICT ON UPDATE CASCADE
	);