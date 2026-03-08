SELECT COUNT(*)
FROM telco_customer_churn
WHERE TotalCharges IS NULL;


--Check Churn Distribution
select Churn,count(*)
From telco_customer_churn
group by Churn;

--Average Monthly Charges
select avg(MonthlyCharges)
from telco_customer_churn;

--churn rate
select 
round(100.0 * sum(case when churn = 'Yes' Then 1 Else 0 End)/count(*),2)
as churn_percentage 
from telco_customer_churn;

CREATE INDEX idx_churn ON telco_customer_churn(Churn);
CREATE INDEX idx_tenure ON telco_customer_churn(tenure);


--EDA
-- Churn vs Contract Type
Select Churn,Contract,Count(*) as total
from telco_customer_churn
group by contract,churn
order by contract;
--Month-to-month customers usuallynchurn more 

--Churn vs Tenure
select churn,round(avg(tenure),2) as avg_tenure
from telco_customer_churn
group by churn;
--Customer with low tenure churn frequently

----churn vs Monthly Charges
select churn,round(avg(MonthlyCharges),2) as avg_monthly_charge
from telco_customer_churn
group by churn;
--Customer with high Monthly charges churn more

--Senior Citizen Churn Behavior
select 
SeniorCitizen,
Churn,
Count(*) as total
from telco_customer_churn
group by SeniorCitizen,Churn;

--Payment Method Impact
select 
PaymentMethod,
Churn,
Count(*) as total
From telco_customer_churn
group by PaymentMethod,Churn
Order by PaymentMethod;
--Electronic check users churn more

--KPI Queries
--Total Customer
select count(*) from telco_customer_churn;

--Total Churn Customer
select count(*) 
from telco_customer_churn
where Churn = 'Yes'

--Churn Risk Categories
select
customerID,
tenure,
MonthlyCharges,
case
when tenure < 12 and MonthlyCharges > 70 then 'High Risk'
when tenure <24 then 'Medium Risk'
else 'Low Risk'
end as risk_category
from telco_customer_churn;

--Find High Revenue Loss Customer
select
customerID,
MonthlyCharges,
Tenure,
MonthlyCharges * tenure as total_revenue
from telco_customer_churn
where Churn = 'Yes'
order by total_revenue desc
limit 10;
