-- find the accounts that all are closed --
SELECT DISTINCT  status FROM accounts;
SELECT * FROM accounts WHERE status IN("Active" ,"Dormant");
SELECT * FROM accounts where status  <> 'closed' 
SELECT  * from accounts WHERE not status ='closed';

-- ACTIVE SAVINGS/CURRENT
Select * from accounts where status='active' and (account_type ='savings' or account_type = 'current');
 
 -- customer from cbe,chennai,madurai --
 SELECT * FROM 
 -- acc with balance 25k to 1L --
 SELECT * From accounts WHERE current_balance BETWEEN 25000 and 100000;
 SELECT * From accounts WHERE current_balance NOT BETWEEN 25000 and 100000;
 
 -- FIND TRANSACTIONS DURING 2025 --
 SELECT * FROM transactions;
  
  SELECT * FROM transactions where txn_datetime >='2025-01-01' and txn_datetime <= '2025-12-31';
  
  -- name containing raj --
  SELECT * FROM customers WHERE first_name like "%kumar%" or last_name like "%kumar%" ; 
  
   SELECT * FROM customers WHERE first_name like "%raj%" or last_name like "%raj%" ; 
 
  SELECT * FROM customers WHERE first_name like "_____"
 -- 
 