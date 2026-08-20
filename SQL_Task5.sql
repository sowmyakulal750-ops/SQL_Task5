use financial_db;
CREATE TABLE journal_entriess(
    entry_id INT PRIMARY KEY,
    entry_date DATE ,
    account_name VARCHAR (50),
    description VARCHAR (55),
    debit DECIMAL(10,2),
    credit DECIMAL(10,2)
);
INSERT INTO journal_entriess
(entry_id, entry_date, account_name, description, debit, credit)
VALUES
(1, '2026-01-01', 'Cash', 'Capital introduced', 50000, 0),

(2, '2026-01-01', 'Capital', 'Capital introduced', 0, 50000),

(3, '2026-01-03', 'Purchases', 'Goods purchased for cash', 20000, 0),

(4, '2026-01-03', 'Cash', 'Goods purchased for cash', 0, 20000),

(5, '2026-01-05', 'Rent', 'Rent paid in cash', 5000, 0),

(6, '2026-01-05', 'Cash', 'Rent paid in cash', 0, 5000),

(7, '2026-01-10', 'Cash', 'Goods sold for cash', 30000, 0),

(8, '2026-01-10', 'Sales', 'Goods sold for cash', 0, 30000),

(9, '2026-01-15', 'Furniture', 'Furniture purchased for cash', 10000, 0),

(10, '2026-01-15', 'Cash', 'Furniture purchased for cash', 0, 10000);
select * from journal_entriess;
select 
    SUM(debit) as total_debit,
    SUM(credit) as total_credit
    
from journal_entriess;
      select * from journal_entriess;
    
select 
    AVG(debit) as average_debit,
    AVG(credit) as average_credit
    
from journal_entriess;
select
    COUNT(*) as total
from journal_entriess;
      select
	MIN(debit) as minimum_debit,
	MIN(debit) as minimum_credit
from journal_entriess;
select
	MAX(debit) as maximum_debit,
    MAX(credit) as maximum_credit
from jornal_entriess;
select  Account_name,
        COUNT(*) as total
from journal_entriess
group by account_name;

select account_name,
        sum(debit) as total_debit,
        sum(credit) as total_credit
        
from journal_entriess
group by account_name
having sum(debit)>15000;

select account_name,
       count(*) as total
from journal_entriess
group by account_name
having count(*)>1;

select account_name,
        case
        when sum(debit)>sum(credit)
        then sum(debit)-sum(credit)
        else 0
	end as debit_balance,
        case
        when sum(credit)>sum(debit)
        then sum(credit)-sum(debit)
        else 0
	end as credit_balance
from journal_entriess
group by account_name;