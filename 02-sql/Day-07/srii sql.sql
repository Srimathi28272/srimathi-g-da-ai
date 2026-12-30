SELECT * FROM Customers;

SELECT Customers.Customer_id AS c_id,First_name FROM Customers;

SELECT * FROM Customers LIMIT 10;

SELECT CITY,count(CITY) FROM CUSTOMERS group by CITY;

SELECT * FROM Customers LIMIT 10
offset 10;

SELECT *FROM accounts WHERE account_type="Savings" and status;



SELECT * From branches;

SELECT customers.customer_id,first_name,city FROM customers;


SELECT  * From customers WHERE city= 'Coimbatore';

SELECT * From accounts  WHERE status ='Active';

SELECT * From accounts WHERE account_type='Fixed Deposit';

SELECT *FROM accounts WHERE balance > 100000;
branch_id
SELECT *FROM accounts ORDER BY current_balance DESC LIMIT 5;SELECT * FROM transactions WHERE txn_type = "debit" AND amount > "5000";

SELECT * FROM transactions WHERE txn_type = "debit"AND amount > "5000";










