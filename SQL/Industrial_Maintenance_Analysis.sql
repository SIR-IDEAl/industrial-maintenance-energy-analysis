
-- INDUSTRIAL MAINTENANCE ANALYSIS
-- Author: Idele David
-- Tool: Microsoft SQL Server

-- 1. Create database
CREATE DATABASE IndustrialMaintenanceDB;
GO

USE IndustrialMaintenanceDB;
GO


-- 2. Create maintenance table
CREATE TABLE Maintenance (
    Equipment VARCHAR(50),
    MaintenanceDate DATE,
    Downtime INT,
    MaintenanceType VARCHAR(30),
    FailureCause VARCHAR(100),
    RepairCost DECIMAL(12,2),
    ProductionLoss DECIMAL(12,2)
);

-- 3. Create energy table
CREATE TABLE Energy (
    Equipment VARCHAR(50),
    Energy_kWh INT,
    EnergyCost DECIMAL(12,2)
);

-- 3A. Insert maintenance records
INSERT INTO Maintenance
(Equipment, MaintenanceDate, Downtime, MaintenanceType,
 FailureCause, RepairCost, ProductionLoss)
VALUES
('Compressor', '2026-01-05', 20, 'Corrective', 'Bearing failure', 95000, 120000),
('Generator', '2026-01-07', 18, 'Corrective', 'Electrical fault', 93000, 110000),
('Pump', '2026-01-09', 11, 'Preventive', 'Seal wear', 25000, 0),
('Boiler', '2026-01-11', 8, 'Corrective', 'Valve failure', 45000, 60000),
('Conveyor', '2026-01-13', 13, 'Corrective', 'Belt damage', 35000, 45000),
('Compressor', '2026-01-15', 16, 'Corrective', 'Pressure loss', 75000, 100000),
('Generator', '2026-01-17', 12, 'Preventive', 'Routine servicing', 30000, 0),
('Pump', '2026-01-19', 9, 'Corrective', 'Seal leakage', 20000, 35000),
('Boiler', '2026-01-21', 6, 'Preventive', 'Routine servicing', 28000, 0),
('Conveyor', '2026-01-23', 10, 'Preventive', 'Belt misalignment', 18000, 0),
('Compressor', '2026-01-25', 14, 'Corrective', 'Motor fault', 68000, 90000),
('Generator', '2026-01-27', 15, 'Corrective', 'Fuel system fault', 85000, 95000),
('Pump', '2026-01-29', 7, 'Preventive', 'Routine servicing', 22000, 0),
('Boiler', '2026-01-30', 5, 'Preventive', 'Routine servicing', 25000, 0),
('Conveyor', '2026-01-31', 8, 'Corrective', 'Belt damage', 32000, 40000);

-- 3B. Insert reconstructed energy records
INSERT INTO Energy
(Equipment, Energy_kWh, EnergyCost)
VALUES
('Generator', 1250, 187500),
('Compressor', 930, 139500),
('Boiler', 500, 75000),
('Pump', 420, 63000),
('Conveyor', 180, 27000);

-- 4. Total downtime by equipment
SELECT
    Equipment,
    SUM(Downtime) AS Total_Downtime
FROM Maintenance
GROUP BY Equipment
ORDER BY Total_Downtime DESC;

-- 5. Total repair cost by equipment
SELECT
    Equipment,
    SUM(RepairCost) AS Total_Repair_Cost
FROM Maintenance
GROUP BY Equipment
ORDER BY Total_Repair_Cost DESC;

-- 6. Production loss by equipment
SELECT
    Equipment,
    SUM(ProductionLoss) AS Total_Production_Loss
FROM Maintenance
GROUP BY Equipment
ORDER BY Total_Production_Loss DESC;

-- 7. Preventive vs corrective maintenance
SELECT
    MaintenanceType,
    COUNT(*) AS Maintenance_Count,
    SUM(RepairCost) AS Total_Repair_Cost,
    SUM(Downtime) AS Total_Downtime
FROM Maintenance
GROUP BY MaintenanceType;

-- 8. Common failure causes
SELECT
    FailureCause,
    COUNT(*) AS Failure_Count
FROM Maintenance
GROUP BY FailureCause
ORDER BY Failure_Count DESC;

-- 9. Energy consumption and cost by equipment
SELECT
    Equipment,
    SUM(Energy_kWh) AS Total_Energy_kWh,
    SUM(EnergyCost) AS Total_Energy_Cost
FROM Energy
GROUP BY Equipment
ORDER BY Total_Energy_Cost DESC;

-- 10. Combined maintenance and energy costs
SELECT
    M.Equipment,
    SUM(M.RepairCost) AS Repair_Cost,
    E.EnergyCost,
    SUM(M.RepairCost) + E.EnergyCost AS Combined_Cost
FROM Maintenance M
LEFT JOIN Energy E
    ON M.Equipment = E.Equipment
GROUP BY M.Equipment, E.EnergyCost
ORDER BY Combined_Cost DESC;