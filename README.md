Transportation Cost & SLA Optimization Analysis

Project Overview
This project analyzes transportation cost efficiency and SLA (Service Level Agreement) performance across carriers and routes using SQL. The objective was to identify operational inefficiencies, evaluate cost–reliability tradeoffs, and generate strategic insights from shipment-level data.

🎯 Objectives

Measure overall SLA performance
Identify underperforming carriers
Analyze cost efficiency (cost per km)
Evaluate cost vs reliability tradeoff
Quantify fuel surcharge impact
Identify high-cost routes


🗂 Dataset Description

The relational database consists of three core tables:

1️⃣ shipments

shipment_id
route_id
carrier_id
distance_km
total_cost
fuel_surcharge
delay_flag (0 = On Time, 1 = Delayed)

2️⃣ carriers

carrier_id
carrier_name

3️⃣ routes

route_id
route_name

Total records analyzed: 5000 shipments


🛠 Tools Used

MySQL
Excel (data generation & preprocessing)
CSV Import Wizard

📊 Key Analysis Performed

1. Overall SLA Performance
Overall delay rate: 23.34%
Nearly 1 in 4 shipments miss SLA targets.

2. Carrier Performance Analysis
Gamma Freight
Lowest cost per km
Highest delay %
Highest shipment volume
Largest contributor to total delays

🔎 Insight:
The organization appears to be prioritizing cost savings over reliability.

3. Cost Efficiency Analysis
Used weighted cost per km calculation:
SUM(total_cost) / SUM(distance_km)
This ensures fair comparison across carriers regardless of shipment volume.

4. Cost vs Reliability Tradeoff
Combined cost efficiency and delay percentage into a single analytical view to evaluate whether lower-cost carriers were associated with higher delay rates.
Result:
Lower cost correlated with weaker SLA performance.

5. Route-Level Cost Concentration
Identified routes contributing the highest total transportation spend to prioritize optimization efforts.

6. Fuel Surcharge Impact
Measured fuel surcharge as a percentage of total cost to evaluate exposure to fuel price volatility.

## 📊 Dashboard Preview

![SLA Dashboard](Dashboard.png)

🧠 Strategic Insights

Clear cost–reliability tradeoff exists in carrier allocation.
High-volume, low-cost carrier drives majority of delays.
Select routes represent disproportionate cost concentration.
Fuel surcharge contributes measurable exposure to overall spend.
📈 Business Recommendations
Reevaluate volume allocation to lowest-cost carrier.
Introduce performance-based carrier incentives.
Investigate high-delay routes for operational bottlenecks.
Prioritize optimization initiatives on highest-spend routes.
Monitor fuel exposure and renegotiate surcharge terms if needed.

💡 Skills Demonstrated

Relational database design
SQL joins & aggregation
KPI modeling
Weighted efficiency calculations
Performance metric analysis
Business interpretation of operational data
Cost–reliability tradeoff evaluation


🚀 Project Outcome

This project demonstrates the ability to translate raw shipment data into actionable operational insights using SQL, highlighting strategic tradeoffs between cost optimization and service reliability.
