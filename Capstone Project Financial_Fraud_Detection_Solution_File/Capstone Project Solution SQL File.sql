create schema finance;
use finance;

select count(*) as total_transactions from cc_data;

select merchant, count(*) as transaction_count
from cc_data
group by merchant
order by transaction_count desc
limit 10;

select category, avg(amt) as average_transaction_amount
from cc_data
group by category;

select  sum(is_fraud) as fradulent_transactions,
count(*) as total_transactions,
round(sum(is_fraud)* 100/ count(*), 2) as fraud_percentage from cc_data;


select c.trans_date_trans_time, c.cc_num,c.merchant,l.lat, l.long from cc_data c
join location_data l
on c.cc_num = l.cc_num;

select city, city_pop from cc_data
order by city_pop desc
limit 1;



select
min(trans_date_trans_time) as earliest_date,
max(trans_date_trans_time) as latest_date
from cc_data;


select sum(amt) as total_amount_spent
from cc_data;


select category, count(*) as transaction from cc_data
group by category;


select gender, avg(amt) as transaction_amount from cc_data
group by gender;



select dayname (str_to_date(trans_date_trans_time, '%d-%m-%y')) as day_of_week, 
avg(amt) as average_transaction_amount from cc_data
group by day_of_week 
order by average_transaction_amount desc
limit 1;

