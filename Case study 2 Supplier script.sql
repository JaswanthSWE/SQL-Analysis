/**************************************************************************

Name	:	Code for Supplier DB 
Author	:	Jaswanth
Date	:	9 Sep 2025

Purpose :	The script will created D and few tables in the store info about supply  

***************************************************************************/

Create Database Supplier 
use Supplier 

CREATE TABLE SupplierMaster( 
SID				INT			 PRIMARY KEY , 
NAME			VARCHAR(40)		NOT NULL , 
CITY			CHAR(6)		NOT NULL,
GRADE			TINYINT		NOT NULL CHECK  (GRADE > 0 OR GRADE <=4),
)

SELECT * FROM SuppliermASTER

INSERT INTO SupplierMaster(SID,NAME,CITY,GRADE) VALUES (101,'Ravi','Paris',3)

INSERT INTO SupplierMaster(SID,NAME,CITY,GRADE) VALUES (102,'Rama','Rome',3)
INSERT INTO SupplierMaster(SID,NAME,CITY,GRADE) VALUES (103,'Arjun','Delhi',3)
INSERT INTO SupplierMaster(SID,NAME,CITY,GRADE) VALUES (104,'Vikas','Goa',3)
INSERT INTO SupplierMaster(SID,NAME,CITY,GRADE) VALUES (105,'Varun','Hyd',3)
INSERT INTO SupplierMaster(SID,NAME,CITY,GRADE) VALUES (106,'Divya','Tpg',3) -- TPG FULL FORM Tadepalligudem 
INSERT INTO SupplierMaster(SID,NAME,CITY,GRADE) VALUES (107,'Priya','Cairo',3)
INSERT INTO SupplierMaster(SID,NAME,CITY,GRADE) VALUES (108,'Siva','BVTR',3) --BVTR FULL FORM Bhimavaram
INSERT INTO SupplierMaster(SID,NAME,CITY,GRADE) VALUES (109,'Kumar','Tokyo',3)
INSERT INTO SupplierMaster(SID,NAME,CITY,GRADE) VALUES (110,'Kavya','Mumbai',3)
GO
INSERT INTO SUPPLIERMASTER(SID,NAME,CITY,GRADE) VALUES (112,'Matthew','raja',5)
INSERT INTO SUPPLIERMASTER(SID,NAME,CITY,GRADE) VALUES (112,'MiaU','BHM',5)
INSERT INTO SUPPLIERMASTER(SID,NAME,CITY,GRADE) VALUES (113,'Michael','Chitto',5)
INSERT INTO SUPPLIERMASTER(SID,NAME,CITY,GRADE) VALUES (114,'Mason','DIVAI',5)
INSERT INTO SUPPLIERMASTER(SID,NAME,CITY,GRADE) VALUES (115,'Maia','FUNPUR',5)
INSERT INTO SUPPLIERMASTER(SID,NAME,CITY,GRADE) VALUES (116,'Mark','ELURE',5)
INSERT INTO SUPPLIERMASTER(SID,NAME,CITY,GRADE) VALUES (117,'Mackenzie','GUNTER',5)




use Supplier 
CREATE TABLE PartMaster(
	PID				TINYINT			PRIMARY KEY,
	NAME			VARCHAR(40)		NOT NULL,
	PRICE			MONEY			NOT NULL,
	CATEGORY		TINYINT			NOT NULL,
	QTYONHAND		INTEGER			NULL,
	);
	sp_help partmaster
	select * from partmaster
	USE sUPPLIER
	INSERT INTO PARTMASTER(PID ,NAME ,PRICE ,CATEGORY ,QTYONHAND) VALUES
	(1, 'Steel Rod', 150.00, 1, 500)
	INSERT INTO PARTMASTER(PID ,NAME ,PRICE ,CATEGORY ,QTYONHAND) VALUES
	(2, 'Copper Wire', 75.50, 2, 1200),
	(3, 'Aluminum Sheet', 220.00, 1, 300),
	(4, 'Plastic Tube', 45.00, 3, 800),
	(5, 'Rubber Seal', 30.00, 3, 1500),
	(6, 'Glass Panel', 180.00, 4, 250),
	(7, 'Circuit Board', 350.00, 2, 100),
	(8, 'LED Bulb', 60.00, 2, 600),
	(9, 'Motor Coil', 500.00, 1, 75),
	(10, 'Fan Blade', 90.00, 3, 400)
	GO

use Supplier 
CREATE TABLE SupplyDetails(
	PID					TINYINT			NOT NULL FOREIGN KEY REFERENCES PartMaster (PID),
	SID					INTEGER			NOT NULL FOREIGN KEY REFERENCES SupplierMaster(SID),
	DATEOFSUPPLY		DATETIME		NOT NULL,
	CITY				VARCHAR(40)		NOT NULL,
	QTYSUPPLED			INTEGER			NOT NULL,
);

SELECT * FROM SupplyDetails

INSERT INTO SupplyDetails (PID, SID, DATEOFSUPPLY, CITY, QTYSUPPLED) VALUES
(1, 101, '2025-09-01', 'Paris', 200),
(2, 102, '2025-09-02', 'Rome', 500),
(3, 103, '2025-09-03', 'Delhi', 150),
(4, 104, '2025-09-04', 'Goa', 300),
(5, 105, '2025-09-05', 'Hyd', 400),
(6, 106, '2025-09-06', 'Tpg', 100),
(7, 107, '2025-09-07', 'Cairo', 250),
(8, 108, '2025-09-08', 'BVTR', 350),
(9, 109, '2025-09-09', 'Tokyo', 75),
(10, 110, '2025-09-10', 'Mumbai', 180);
INSERT INTO SupplyDetails  (PID, SID, DATEOFSUPPLY, CITY, QTYSUPPLED) VALUES
(9, 103,'2025-09-11','Delhi',25)
INSERT INTO SupplyDetails VALUES (5, 104,'2025-09-11','Goa',200)

INSERT INTO SupplyDetails VALUES (8, 107,'2025-09-11','Cairo ',300)
INSERT INTO SupplyDetails VALUES (3, 113,'2024-01-21','Penugonda',8)


--List all suppliers from SupplierMaster with GRADE greater than 2, showing NAME and CITY.
SELECT NAME,CITY 
FROM SupplierMaster 
WHERE GRADE >= 2
 
 UPDATE SupplierMaster 
 SET GRADE = 2
 WHERE NAME LIKE 'P%' AND NAME LIKE '%EL'


 
SELECT GRADE ,COUNT(*)
FROM SupplierMaster
GROUP BY GRADE

--Find the total QTYONHAND for parts in PartMaster where CATEGORY is 1.
SELECT SUM(QTYONHAND) AS TOTAL_CATEGORY_1
FROM PARTMASTER
WHERE CATEGORY = 1

SELECT 'SELECT * FROM  '+NAME FROM SYS.TABLES
SELECT * FROM  SupplierMaster
SELECT * FROM  PartMaster
SELECT * FROM  SupplyDetails

--Show the part names and supplier names from PartMaster, SupplyDetails, and SupplierMaster where DATEOFSUPPLY is in 2025.

SELECT SM.NAME AS SUPPLIER_NAMES,PM.NAME AS PART_NAME
FROM PARTMASTER PM 
JOIN  SUPPLYDETAILS SD ON  PM.PID = SD.PID 
JOIN SUPPLIERMASTER SM ON  SM.SID = SD.SID
WHERE DATEPART(YY,DATEOFSUPPLY) = 2025

--Count the number of parts supplied by each supplier in SupplyDetails, grouped by supplier NAME, only for suppliers from 'DELHI'.
SELECT SM.NAME,COUNT(SD.PID)
FROM  SUPPLYDETAILS  SD
JOIN SUPPLIERMASTER SM ON  SD.SID = SM.SID
WHERE SM.CITY = 'DELHI'
GROUP BY SM.NAME;

--Update the PRICE in PartMaster by 15% for parts that have been supplied more than once in SupplyDetails.
UPDATE PARTMASTER
SET PRICE = PRICE * 0.95
WHERE PID IN (
				SELECT	PID
				FROM SUPPLYDETAILS 
				GROUP BY PID
				HAVING COUNT(*) > 1
			);




--List all parts from PartMaster where PRICE is greater than 50, showing NAME and CATEGORY.

SELECT PM.NAME,CATEGORY 
FROM PartMaster PM 
WHERE PRICE > 50;

--Find the average QTYSUPPLED in SupplyDetails for supplies from 'Mumbai'.

SELECT AVG(QTYSUPPLED) 
FROM SupplyDetails
WHERE CITY = 'Mumbai'


--Show the supplier names and total QTYSUPPLED from SupplierMaster and SupplyDetails for suppliers with GRADE 3 or higher, grouped by supplier.
SELECT		SM.NAME, SUM(SD.QTYSUPPLED) AS TOTAL
FROM		SupplierMaster SM 
			JOIN SupplyDetails SD ON SD.SID = SM.SID
WHERE SM.GRADE >= 3 AND SD.DATEOFSUPPLY BETWEEN '2024-01-01' AND '2025-12-31'
GROUP BY SM.NAME
ORDER BY TOTAL DESC;


--Update the QTYONHAND in PartMaster to subtract 10 for parts supplied in October 2025 from SupplyDetails.
UPDATE	PM
SET		PM.QTYONHAND = PM.QTYONHAND - 10
FROM	PartMaster PM 
		JOIN SupplyDetails SD ON SD.PID = PM.PID
WHERE SD.DATEOFSUPPLY BETWEEN '2025-01-01' AND '2025-01-31'

--List the part names that have never been supplied (no records in SupplyDetails), from PartMaster.

SELECT NAME
FROM  PartMaster
WHERE PID NOT IN (
					SELECT PID
					FROM SupplyDetails
					)
INSERT INTO PartMaster VALUES (11,	'Keyboard',	220.00,	1,	80)

select * FROM PartMaster

SELECT PM.NAME
FROM PartMaster PM LEFT JOIN SupplyDetails SD ON PM.PID = SD.PID
WHERE SD.PID IS NULL;


--List all parts from PartMaster with CATEGORY 2 or 3, showing NAME and QTYONHAND.

SELECT NAME, QTYONHAND
FROM  PartMaster 
WHERE CATEGORY = 2 OR CATEGORY = 3  

--Find the supplier with the highest total QTYSUPPLED in SupplyDetails, showing NAME and total quantity from SupplierMaster.


WITH CTE AS( 
select SM.NAME,SUM(QTYSUPPLED) AS TOTAL,
		DENSE_Rank () OVER (ORDER BY SUM(QTYSUPPLED) DESC) AS RANK
FROM SupplierMaster SM 
	JOIN SupplyDetails SD ON SM.SID = SD.SID
GROUP BY SM.NAME
)
					SELECT NAME,TOTAL
					FROM CTE
					WHERE RANK = 1
				

-- 2
WITH SupplierTotals AS (
    SELECT SM.NAME, SUM(SD.QTYSUPPLED) AS TotalSupplied
    FROM SupplierMaster SM
    JOIN SupplyDetails SD ON SM.SID = SD.SID
    GROUP BY SM.NAME
)
SELECT NAME, TotalSupplied,
       RANK() OVER (ORDER BY TotalSupplied DESC) AS RankScore,
       DENSE_RANK() OVER (ORDER BY TotalSupplied DESC) AS DenseRankScore
FROM SupplierTotals;



CREATE VIEW VW_highest_total_QTYSUPPLED 
AS
select SM.NAME,SUM(QTYSUPPLED) AS TOTAL,
		DENSE_Rank () OVER (ORDER BY SUM(QTYSUPPLED) DESC) AS RANK
FROM SupplierMaster SM 
	JOIN SupplyDetails SD ON SM.SID = SD.SID
GROUP BY SM.NAME;


SELECT * FROM VW_highest_total_QTYSUPPLED WHERE RANK = 9;

--Show the part names and supply dates from PartMaster and SupplyDetails where QTYSUPPLED is less than 50 and CITY is 'Chennai'.

SELECT PM.NAME,format(SD.DATEOFSUPPLY,'dd-MM-yyyy') as DATEOFSUPPLY
FROM PARTMASTER PM 
	JOIN SUPPLYDETAILS SD ON PM.PID = SD.PID
WHERE QTYSUPPLED < 50 AND CITY = 'Chennai' 


SELECT LEN('Chennai')



--Update the GRADE in SupplierMaster to 4 for suppliers who supplied more than 100 total QTYSUPPLED in SupplyDetails.

UPDATE SUPPLIERMASTER
SET GRADE = 4
WHERE SID IN (
			SELECT SID 
			FROM SUPPLYDETAILS
			WHERE NAME LIKE 'MI%'
			GROUP BY SID
		 );


SELECT * FROM SUPPLIERMASTER WHERE NAME  LIKE 'MI%'

--Create a view named SupplierSummary that shows supplier names, cities, and total QTYSUPPLED from SupplierMaster and SupplyDetails, then query it to list only suppliers with total QTYSUPPLED greater than 50.
Create  view VW_SupplierSummary as
SELECT		SM.NAME,SM.CITY,SUM(SD.QTYSUPPLED) AS TOTAL_SUPPLED
FROM		SUPPLIERMASTER SM 
			JOIN SUPPLYDETAILS SD ON SM.SID = SD.SID
GROUP BY SM.NAME,SM.CITY


SELECT * 
FROM  VW_SupplierSummary 
WHERE TOTAL_SUPPLED > 50


SP_HELPTEXT 'VW_SupplierSummary'

SELECT * FROM VW_SupplierSummary


--Easy Warm-Up: List all suppliers from SupplierMaster with CITY starting with 'M', showing NAME and GRADE (sorted by GRADE descending).

SELECT NAME,GRADE 
FROM SupplierMaster 
WHERE CITY LIKE'M%'
ORDER BY NAME DESC

SELECT * FROM SUPPLIERMASTER 

---Aggregate Adventure: Find the average PRICE of parts in PartMaster where CATEGORY = 2, rounded to 2 decimals.
SELECT ROUND(AVG(PRICE),2) AS TOTAL
FROM	PARTMASTER
WHERE CATEGORY = 2



--Join Jamboree: Show supplier names and the number of parts they've supplied from SupplierMaster and SupplyDetails, only for suppliers with GRADE >= 3, grouped by supplier.'
SELECT SP.NAME , COUNT(PM.PID) AS TOTAL 
FROM SupplierMaster SP 
JOIN SupplyDetails SD ON SP.SID = SD.SID
join PartMaster PM ON SD.PID = PM.PID 
WHERE GRADE >= 3
GROUP BY SP.NAME


---Update Shenanigans: Increase the PRICE in PartMaster by 10% for parts with QTYONHAND less than 100.

UPDATE PARTMASTER
SET PRICE = PRICE * 1.10
WHERE QTYONHAND < 100

--CTE Craziness: Use a CTE to rank parts in PartMaster by PRICE descending, then select the top 3 part names and their prices.
				WITH CTE AS (
				SELECT	NAME,PRICE, DENSE_RANK() OVER (ORDER BY PRICE DESC) AS TOTAL
				FROM	PARTMASTER
				)
					SELECT NAME,PRICE
					FROM CTE C 
					WHERE TOTAL <= 3


--View Basics: Create a view named LowStockParts that shows part names and QTYONHAND from PartMaster where QTYONHAND < 100.
Create  view VW_LowStockParts  AS
SELECT NAME,QTYONHAND 
FROM	PARTMASTER 
WHERE QTYONHAND < 100;

SELECT * FROM VW_LowStockParts;



--Join Joy: Create a view named SupplierDeliveries that lists supplier names, part names, and DATEOFSUPPLY from SupplierMaster, SupplyDetails, and PartMaster for supplies in 2025.
CREATE VIEW VW_SUPPLIERDELIVERIES AS
SELECT SM.NAME AS SUPPLIER_NAME,PM.NAME AS PART_NAME ,FORMAT(SD.DATEOFSUPPLY,'dd-MM-yyyy') as DATEOFSUPPLY
FROM SUPPLIERMASTER SM 
	JOIN SUPPLYDETAILS SD ON SM.SID = SD.SID 
	JOIN PARTMASTER PM ON PM.PID = SD.PID
	WHERE DATEPART(YY,DATEOFSUPPLY) = 2025;


--Aggregate View: Create a view named CitySupplyTotals that shows cities from SupplyDetails and the total QTYSUPPLED per city, grouped by city.
CREATE  VIEW  VW_CITYSUPPLYTOTALS AS
SELECT CITY,SUM(QTYSUPPLED) AS TOTAL_SUPPLED
FROM SUPPLYDETAILS
GROUP BY CITY

SELECT * FROM VW_CITYSUPPLYTOTALS;

--Filtered Fancy: Create a view named TopSuppliers that shows supplier names and total QTYSUPPLED from SupplierMaster and SupplyDetails for suppliers with GRADE >= 3, grouped by supplier name.
Create  view  VW_TopSuppliers AS
SELECT SM.NAME,SUM(SD.QTYSUPPLED) AS TO_SUPPLED
FROM SupplierMaster SM
		JOIN SupplyDetails SD ON SM.SID = SD.SID 
WHERE GRADE >=3
GROUP BY SM.NAME

SELECT * FROM VW_TopSuppliers;

--Nested View Twist: Create a view named HighValueParts that uses the LowStockParts view and adds a condition to show only parts with PRICE > 50.
	
	Create  view VW_HighValueParts AS

--Create a view named RecentSupplies that shows supplier names, part names, and DATEOFSUPPLY for supplies made after January 1, 2024

Create  view VW_RecentSupplies AS
SELECT SM.NAME AS Supplies_NAME ,PM.NAME AS PART_NAME,FORMAT(SD.DATEOFSUPPLY,'dd-MM-yyyy') AS DATEOFSUPPLIES
FROM PartMaster PM 
	JOIN SupplyDetails SD ON PM.PID = SD.PID
	JOIN SupplierMaster SM ON SM.SID = SD.SID
WHERE DATEOFSUPPLY >= '01-01-2024'

-- Create a view named HyderabadSuppliers that lists supplier names and part names for supplies where the supplier’s CITY is 'Hyderabad'

Create  view VW_HyderabadSuppliers AS 
SELECT SM.NAME AS SUPPLIER_NAME,PM.NAME AS PART_NAME 
FROM PartMaster PM 
	JOIN SupplyDetails SD ON PM.PID = SD.PID
	JOIN SupplierMaster SM ON SM.SID = SD.SID
WHERE SM.CITY = 'HYD'
GROUP BY PM.NAME,SM.NAME

--Create a view named SupplierPartGrades that shows supplier names, part names, and supplier GRADE for all supplies.

CREATE VIEW VW_SupplierPartGrades AS 
SELECT SM.NAME AS SUPPLIER_NAME,PM.NAME AS PART_NAME,SM.GRADE
FROM PartMaster PM 
	JOIN SupplyDetails SD ON PM.PID = SD.PID
	JOIN SupplierMaster SM ON SM.SID = SD.SID

--Create a view named Supplies2023 that lists part names and quantity supplied (QTYSUPPLED) for supplies made in the year 2023.
Create  view VW_Supplies2023 AS
SELECT PM.NAME AS PART_NAME,SD.QTYSUPPLED
FROM PartMaster PM 
	JOIN SupplyDetails SD ON PM.PID = SD.PID
WHERE DATEPART(YY,SD.DATEOFSUPPLY) = '2023'

--Create a view named EliteSuppliers that shows supplier names and part names for suppliers with GRADE = 5

Create  view VW_EliteSuppliers
SELECT SM.NAME AS SUPPLIER_NAME,PM.NAME AS PART_NAME 
FROM PartMaster PM 
	JOIN SupplyDetails SD ON PM.PID = SD.PID
	JOIN SupplierMaster SM ON SM.SID = SD.SID
WHERE SM.GRADE = 5



--Basic Filter List all supplies made on or after January 1, 2023.
SELECT 
	SM.NAME AS SUPPLYER_NAME,
	SD.DATEOFSUPPLY 
FROM
	 SupplierMaster SM
	JOIN SUPPLYDETAILS SD ON SM.SID = SD.SID
WHERE 
	SD.DATEOFSUPPLY >= '2023-01-01'


--Month Extraction Show part names and supply months for all supplies. Use DATENAME().

SELECT	PM.NAME,DATENAME(MM,SD.DATEOFSUPPLY) AS MONTH
FROM
	 PARTMASTER PM
	JOIN SUPPLYDETAILS SD ON PM.PID = SD.PID;




--Weekend Supplies List supplies where DATEPART(WEEKDAY, DATEOFSUPPLY) falls on Saturday or Sunday.

SELECT PM.NAME AS PART_NAME,SM.NAME AS SUPPLYER_NAME ,SD.DATEOFSUPPLY AS DATE
FROM PARTMASTER PM 
	JOIN SUPPLYDETAILS SD ON PM.PID = SD.PID
	JOIN SUPPLIERMASTER SM ON SM.SID = SD.SID
WHERE
	DATEPART(WEEKDAY, DATEOFSUPPLY) IN (1,7) 

--Leap Year Check Find all supplies made in leap years. Use DATEPART(YY, DATEOFSUPPLY) and leap year logic.

SELECT PM.NAME AS PART_NAME,SM.NAME AS SUPPLYER_NAME ,SD.DATEOFSUPPLY AS DATE
FROM PARTMASTER PM 
	JOIN SUPPLYDETAILS SD ON PM.PID = SD.PID
	JOIN SUPPLIERMASTER SM ON SM.SID = SD.SID
WHERE 
(
		(DATEPART(YY,SD.DATEOFSUPPLY) % 400 = 0)
		OR
		(DATEPART(YY,SD.DATEOFSUPPLY) % 4 = 0 AND DATEPART(YY,SD.DATEOFSUPPLY)	% 100 <> 0)
	  );
	  


	  SELECT P.NAME AS PART_NAME, 
       SM.NAME AS SUPPLIER_NAME, 
       SO.DATEOFSUPPLY AS DATE
FROM PARTMASTER P
JOIN SUPPLYDETAILS SO ON P.PID = SO.PID
JOIN SUPPLIERMASTER SM ON SM.SID = SO.SID
WHERE (DATEPART(YY, SO.DATEOFSUPPLY) % 4 = 0 AND DATEPART(YY, SO.DATEOFSUPPLY) % 100 != 0) OR (DATEPART(YY, SO.DATEOFSUPPLY) % 400 = 0);

--Date Range Join Join SupplyDetails with PartMaster and show supplies between '2023-06-01' and '2023-12-31'.
SELECT PM.NAME AS PART_NAME,SD.DATEOFSUPPLY AS DATE
FROM PARTMASTER PM 
	JOIN SUPPLYDETAILS SD ON PM.PID = SD.PID
WHERE 
	SD.DATEOFSUPPLY BETWEEN '2023-06-01' and '2023-12-31'


--Age of Supply Calculate how many days ago each supply was made using DATEDIFF().

SELECT PM.NAME AS PART_NAME,SD.DATEOFSUPPLY AS DATE,
DATEDIFF(DD,SD.DATEOFSUPPLY,CURRENT_TIMESTAMP) AS TOTAL_DAYS
FROM PARTMASTER PM 
	JOIN SUPPLYDETAILS SD ON PM.PID = SD.PID

	se



--First Supply of Each Year For each year, show the first supply record using ROW_NUMBER() or MIN(DATEOFSUPPLY).

WITH RankedSupplies AS (
    SELECT 
        PM.NAME AS PART_NAME,
        SM.NAME AS SUPPLIER_NAME,
        SD.DATEOFSUPPLY,
        DATEPART(YY, SD.DATEOFSUPPLY) AS SUPPLY_YEAR,
        ROW_NUMBER() OVER (
            PARTITION BY DATEPART(YY, SD.DATEOFSUPPLY)
            ORDER BY SD.DATEOFSUPPLY ASC
        ) AS RN
    FROM PartMaster PM
    JOIN SupplyDetails SD ON PM.PID = SD.PID
    JOIN SupplierMaster SM ON SM.SID = SD.SID
)
SELECT *
FROM RankedSupplies
WHERE RN = 1;

SELECT
    YEAR(SD.DATEOFSUPPLY) AS SUPPLY_YEAR,
    MIN(SD.DATEOFSUPPLY) AS FIRST_SUPPLY_DATE
FROM
    SUPPLYDETAILS SD
GROUP BY
    YEAR(SD.DATEOFSUPPLY);



	WITH FirstSupply AS (
    SELECT
        DATEPART(YEAR, SD.DATEOFSUPPLY) AS SUPPLY_YEAR,
        ROW_NUMBER() OVER (
            PARTITION BY DATEPART(YEAR, SD.DATEOFSUPPLY)
            ORDER BY SD.DATEOFSUPPLY
        ) AS RN
    FROM PartMaster PM
    JOIN SupplyDetails SD ON PM.PID = SD.PID
    JOIN SupplierMaster SM ON SM.SID = SD.SID
)
SELECT *
FROM FirstSupply
WHERE RN = 1;
















--List the month-wise average supply of parts supplied for all parts. Provide the information only if the average is higher than 20.
CREATE VIEW VW_TOTALSUPPLYES AS 
SELECT		DATENAME(MM,SD.DATEOFSUPPLY) AS DATEOFSUPPLY, 
			PM.NAME AS PART_NAME,
			AVG(QTYSUPPLED) AS AVARAGE_SUPPLY
FROM		PartMaster PM
			JOIN SupplyDetails SD ON PM.PID = SD.PID
GROUP BY	DATENAME(MM,SD.DATEOFSUPPLY),
			PM.NAME;

-- This INSERT will succeed, just like before.
-- THIS COMMAND SHOULD FAIL DUE TO SCHEMABINDING!
ALTER TABLE SupplyDetails
DROP COLUMN CITY;

--List the names of the Suppliers who do not supply part with PID ‘1’.

SELECT NAME,SID
FROM SupplierMaster
WHERE SID NOT IN ( 
						SELECT SD.SID
						FROM SupplyDetails SD 
						WHERE SD.PID = 1
			);


--List the part id, name, price and difference between price and average price of all parts.
SELECT
		PID,
		NAME,
		PRICE,
		FORMAT(PRICE - (SELECT AVG(PRICE) FROM PartMaster), 'N2') AS AVARAGE
FROM 
	PartMaster



--List the names of the suppliers who have supplied at least one part where the quantity supplied is lower than 10.


CREATE VIEW VW_IN_SM_SD AS
SELECT  *
FROM SupplierMaster 
WHERE SID IN ( 
					SELECT SID 
					FROM	SupplyDetails
				);


SELECT * FROM VW_IN_SM_SD 
SP_HELPTEXT 'VW_IN_SM_SD'
--List the names of the suppliers who live in a city where no supply has been made.

SELECT SID,NAME,CITY
FROM SupplierMaster S
WHERE  NOT EXISTS (
						SELECT	1 
						FROM	SupplyDetails SD
						WHERE SD.SID = S.SID
					);


SELECT SID,NAME,CITY
FROM SupplierMaster S
WHERE NOT EXISTS (
					SELECT 1
					FROM SupplyDetails SD
					WHERE SD.SID = S.SID
			   	);

SELECT SID,NAME,CITY
FROM   SupplierMaster
where SID NOT IN ( 
				SELECT SID
				FROM SupplyDetails
			)



--List the names of the parts which have not been supplied in the month of May 2019.

SELECT NAME
FROM PartMaster
WHERE PID  NOT IN (
				SELECT PID
				FROM SupplyDetails
				WHERE DATEPART(MM,DATEOFSUPPLY)  = 5
					  AND DATEPART(YY,DATEOFSUPPLY) = 2019
			);
		

--List name and Price category for all parts. Price category has to be displayed as “Cheap” if price is less than 100, “Medium” if the price is greater than or equal to 100 and less than 500, and “Costly” if the price is greater than or equal to 500.

                   
SELECT NAME, PRICE, CATEGORY AS QUALITY  ,
			(
			CASE
			WHEN PRICE < 100 THEN 'CHEAP'
			WHEN PRICE >=100 AND PRICE <500 THEN 'MEDIUM'
			WHEN PRICE > 500 THEN 'COSTLY'
			END) AS CATEGORY
FROM PARTMASTER
ORDER BY PRICE ASC


--List the most recent supply details with information on Product name, price and no. of days elapsed since the latest supply.

SELECT	
	PM.NAME AS PART_NAMES,
	PM.PRICE,
	FORMAT(SD.DATEOFSUPPLY,'yyyy-MM-dd') as DOS,
	DATEDIFF(DD,SD.DATEOFSUPPLY,GETDATE()) AS DAYS_ELAPSED
FROM 
	PARTMASTER PM 
	JOIN SUPPLYDETAILS SD ON PM.PID = SD.PID 
	WHERE SD.DATEOFSUPPLY = ( SELECT MAX(DATEOFSUPPLY) FROM SUPPLYDETAILS)





--List the names of the suppliers who have supplied exactly 100 units of part P1.
SELECT SM.NAME AS SUPPLIER_NAME
FROM SUPPLYDETAILS SD
JOIN SUPPLIERMASTER SM ON SD.SID = SM.SID
WHERE SD.PID = '1' AND SD.QTYSUPPLED = 100;

SELECT NAME 
FROM PartMaster
WHERE PID IN (SELECT MAX(PID) FROM SupplyDetails)

--List the names of the parts supplied by more than one supplier.
SELECT PM.NAME
FROM 
	SupplyDetails SD
	JOIN PartMaster PM ON SD.PID = PM.PID 
GROUP BY NAME 
HAVING COUNT(DISTINCT SD.SID) > 1

ON SD.PID = PM.PID 
	GROUP BY NAME

SELECT PM.NAME,COUNT(SD.SID) Supplied
FROM 
	SupplyDetails SD
	JOIN PartMaster PM ON SD.PID = PM.PID 
	GROUP BY NAME
	HAVING COUNT(SD.SID) > 1



--List the names of the parts whose price is less than the average price of parts.
WITH CTE AS (
    SELECT
        AVG(PRICE) AS AVARAGE
    FROM
        PartMaster
)
SELECT
    PM.NAME
FROM
    PartMaster PM
JOIN
    CTE C ON 1=1
WHERE
    PM.PRICE < C.AVARAGE;
-------------------------------------------------------------------------------------
SELECT NAME
FROM PartMaster
WHERE PRICE< ( 
				SELECT  AVG(PRICE) AS AVARAGE
				FROM PartMaster
			);
				
--List the category-wise number of parts; exclude those where the sum is > 100 and less than 500. List in the descending order of sum.

SELECT CATEGORY,COUNT(PID) TOTAL_PARTS
FROM PartMaster
GROUP BY CATEGORY 


--List the supplier name, part name and supplied quantity for all supplies made between 1st and 15th of June 2020.

SELECT SM.NAME AS SUPPLIER_NAME,	
		PM.NAME AS PART_NAME,
		QTYSUPPLED
FROM 
	SupplyDetails SD
	JOIN  SUPPLIERMASTER SM  ON SM.SID = SD.SID
	JOIN PartMaster PM ON SD.PID = PM.PID 
	WHERE SD.DATEOFSUPPLY BETWEEN '2020-06-01' AND '2020-06-15';

--For all products supplied by Supplier S1, List the part name and total quantity.
SELECT PM.NAME,SUM (SD.QTYSUPPLED) AS Quantity
FROM 
	SupplyDetails SD
	JOIN  SUPPLIERMASTER SM  ON SM.SID = SD.SID
	JOIN PartMaster PM ON SD.PID = PM.PID 
	WHERE SM.SID = 101
	GROUP BY PM.NAME

	SELECT * FROM PartMaster WHERE PID IN ( SELECT PID FROM SupplyDetails WHERE PID = 4 )

--For the part with the minimum price, List the latest supply details (Supplier Name, Part id, Date of supply, Quantity Supplied).


WITH CTE AS
(
SELECT 
    SM.NAME AS SUPPLIER_NAME,   
    PM.NAME AS PART_NAME,
    SD.DATEOFSUPPLY,
    SD.QTYSUPPLED,
	ROW_NUMBER() OVER (ORDER BY SD.DATEOFSUPPLY DESC) AS RANK
FROM SupplyDetails SD
JOIN SUPPLIERMASTER SM ON SM.SID = SD.SID
JOIN PartMaster PM ON SD.PID = PM.PID 
WHERE PM.PRICE = (SELECT MIN(PRICE) FROM PartMaster)
)
SELECT * FROM CTE
WHERE RANK = 2



SELECT * FROM SupplierMaster
SELECT * FROM PartMaster
SELECT * FROM SupplyDetails


SELECT *
FROM 
	SupplyDetails SD
	JOIN  SUPPLIERMASTER SM  ON SM.SID = SD.SID
	JOIN PartMaster PM ON SD.PID = PM.PID 
	


