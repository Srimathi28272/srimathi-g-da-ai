-- total balance across all accounts--
SELECT sum(current_balance) as total_balance from accounts;

-- average account balance --
SELECT avg(current_balance) as average From accounts;

-- how many account records are availabe
select count(account_id) from accounts;

-- count the no null customer id --
SELECT count(distinct customer_id) FROM accounts;

-- highest and lowest account balance  Max(current_balance) as highest_balance,Min(current_balance) as lowest_balance from accounts;

-- overall summary of accounts --> total balance,account type,total account,status wise account

 SELECT status,count(*) from accounts group by status;
 
 -- total balance by account type --
 select account_type, count(*) from accounts group by account_type;
 
 -- no of transaction by transaction type --
 select distinct txn_type,count(*) from transactions group by txn_type;
  
  -- no of time each channel --
  select distinct channel, count(*) from transactions group by channel;

-- transaction analysis bt channel --
select count(distinct channel)as no_of_channel from transactions;

-- no of channel uesd --
  select distinct channel,(count(*)) from transactions group by channel;
  
  -- finding highest no of times a channel uesd --
   select distinct channel,count(*) from transactions group by channel order by channel desc limit 1;
   
   -- Calculate the total balance of all account --
SELECT sum(current_balance) from accounts;  

-- Find the number of unique customers in accounts --
SELECT DISTINCT customer_id FROM accounts;

-- Find the average transaction amount for each transaction type --
select distinct txn_type,avg(amount) from transactions group by txn_type;

-- Display only channels having more than 500 transactions --
select distinct channel,count(*) from transactions group by channel having count(*) >500;

-- Find the highest transaction amount for each channel--
SELECT distinct channel,MAX(amount) AS highest_transaction_amount FROM transactions GROUP BY channel;

-- Find account types with an average balance greater than ₹75,000 --
select account_type,avg(current_balance) from accounts group by account_type having avg(current_balance) > 75000;

-- Calculate total debit and credit amounts separately. --
SELECT  txn_type,sum(amount) FROM transactions group by txn_type;

-- Find the top five channels based on transaction value. --
SELECT channel,max(amount) from transactions group by channel order by channel desc limit 5;

-- Management wants to compare debit and credit transactions across different channels --
SELECT channel, txn_type, SUM(amount) AS total_amount
FROM transactions
GROUP BY channel, txn_type;

-- The CFO wants to see only account types having a total balance greater than ₹10 lakh. --
SELECT DISTINCT account_type from accounts GROUP BY account_type having sum(current_balance)>100000;

-- find active accounts and display only account types having more than 100 accounts --
SELECT account_type,count(*) from accounts WHERE status="active" group by account_type having count(*)>100;

-- 4. understand: TrustBank wants to classify account balances. --
SELECT
    account_id,
    current_balance,
    CASE
        WHEN current_balance >= 100000 THEN 'High Balance'
        WHEN current_balance >= 50000 THEN 'Medium Balance'
        ELSE 'Low Balance'
    END AS balance_category
FROM accounts;




   

   
   
   
  
 

 

 