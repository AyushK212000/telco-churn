use teleco_churn;

-- SELECT COUNT(TotalCharges) AS BLANK_TotalCharges from customers
-- WHERE TRIM(TotalCharges) = '';

-- SELECT customerID, tenure, MonthlyCharges, TotalCharges from customers
-- WHERE TRIM(TotalCharges) = '';

-- Setting Blank to NULL
-- SET SQL_SAFE_UPDATES = 0;
-- UPDATE customers
-- SET TotalCharges = NULL 
-- WHERE TRIM(TotalCharges) = '';


-- Changing the TotalCharge column type to number
ALTER TABLE customers MODIFY TotalCharges DECIMAL(10 , 2);

