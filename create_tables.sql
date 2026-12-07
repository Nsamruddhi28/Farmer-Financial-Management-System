1. 01_create_tables.sql
  
CREATE DATABASE farmer_finance_db;

USE farmer_finance_db;

-- Table 1: Farmers
CREATE TABLE Farmers (
    Farmer_ID INT PRIMARY KEY AUTO_INCREMENT,
    Farmer_Name VARCHAR(100) NOT NULL,
    Mobile VARCHAR(15),
    Village VARCHAR(100)
);

-- Table 2: Shop Credit
CREATE TABLE Shop_Credit (
    Credit_ID INT PRIMARY KEY AUTO_INCREMENT,
    Farmer_ID INT NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    Purchase_Date DATE,
    Description VARCHAR(255),
    FOREIGN KEY (Farmer_ID) REFERENCES Farmers(Farmer_ID)
);

-- Table 3: Shop Payments
CREATE TABLE Shop_Payments (
    Payment_ID INT PRIMARY KEY AUTO_INCREMENT,
    Farmer_ID INT NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    Payment_Date DATE,
    FOREIGN KEY (Farmer_ID) REFERENCES Farmers(Farmer_ID)
);

-- Table 4: Produce Settlements
CREATE TABLE Produce_Settlements (
    Settlement_ID INT PRIMARY KEY AUTO_INCREMENT,
    Farmer_ID INT NOT NULL,
    Gross_Amount DECIMAL(10,2) NOT NULL,
    Commission DECIMAL(10,2) NOT NULL,
    Net_Amount DECIMAL(10,2) NOT NULL,
    Sale_Date DATE,
    FOREIGN KEY (Farmer_ID) REFERENCES Farmers(Farmer_ID)
);

-- Table 5: Farmer Payouts
CREATE TABLE Farmer_Payouts (
    Payout_ID INT PRIMARY KEY AUTO_INCREMENT,
    Farmer_ID INT NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    Payout_Date DATE,
    FOREIGN KEY (Farmer_ID) REFERENCES Farmers(Farmer_ID)
);



2. 02_insert_sample_data.sql

USE farmer_finance_db;

-- Insert Farmers
INSERT INTO Farmers
(Farmer_Name, Mobile, Village)
VALUES
('Rahul Patil', '9876543210', 'Mahabaleshwar'),
('Amit Shinde', '9876543211', 'Panchgani'),
('Rohit Jadhav', '9876543212', 'Wai');

-- Rahul's Shop Credit
INSERT INTO Shop_Credit
(Farmer_ID, Amount, Purchase_Date, Description)
VALUES
(1, 5000, '2026-12-01', 'Mulching paper and boxes');

-- Rahul's Shop Payment
INSERT INTO Shop_Payments
(Farmer_ID, Amount, Payment_Date)
VALUES
(1, 1000, '2026-12-03');

-- Rahul's Produce Settlement
INSERT INTO Produce_Settlements
(Farmer_ID, Gross_Amount, Commission, Net_Amount, Sale_Date)
VALUES
(1, 15000, 1500, 13500, '2026-12-04');

-- Rahul's Payout
INSERT INTO Farmer_Payouts
(Farmer_ID, Amount, Payout_Date)
VALUES
(1, 3000, '2026-12-05');



3. 03_farmer_balance_report.sql

USE farmer_finance_db;

SELECT
    f.Farmer_ID,
    f.Farmer_Name,

    COALESCE(sc.total_credit, 0)
    - COALESCE(sp.total_paid, 0)
    AS Shop_Outstanding,

    COALESCE(ps.total_produce, 0)
    - COALESCE(fp.total_payout, 0)
    AS Produce_Outstanding,

    (
        COALESCE(sc.total_credit, 0)
        - COALESCE(sp.total_paid, 0)
        - COALESCE(ps.total_produce, 0)
        + COALESCE(fp.total_payout, 0)
    ) AS Net_Balance,

    CASE
        WHEN (
            COALESCE(sc.total_credit, 0)
            - COALESCE(sp.total_paid, 0)
            - COALESCE(ps.total_produce, 0)
            + COALESCE(fp.total_payout, 0)
        ) > 0
        THEN 'Farmer Owes Uncle'

        WHEN (
            COALESCE(sc.total_credit, 0)
            - COALESCE(sp.total_paid, 0)
            - COALESCE(ps.total_produce, 0)
            + COALESCE(fp.total_payout, 0)
        ) < 0
        THEN 'Uncle Owes Farmer'

        ELSE 'Settled'
    END AS Payment_Status

FROM Farmers f

LEFT JOIN (
    SELECT Farmer_ID, SUM(Amount) AS total_credit
    FROM Shop_Credit
    GROUP BY Farmer_ID
) sc ON f.Farmer_ID = sc.Farmer_ID

LEFT JOIN (
    SELECT Farmer_ID, SUM(Amount) AS total_paid
    FROM Shop_Payments
    GROUP BY Farmer_ID
) sp ON f.Farmer_ID = sp.Farmer_ID

LEFT JOIN (
    SELECT Farmer_ID, SUM(Net_Amount) AS total_produce
    FROM Produce_Settlements
    GROUP BY Farmer_ID
) ps ON f.Farmer_ID = ps.Farmer_ID

LEFT JOIN (
    SELECT Farmer_ID, SUM(Amount) AS total_payout
    FROM Farmer_Payouts
    GROUP BY Farmer_ID
) fp ON f.Farmer_ID = fp.Farmer_ID

ORDER BY f.Farmer_ID;
