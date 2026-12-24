use churn_project;
select count(*) as Total_customers from churn;
show columns from churn;
select count(*) as Total_customers,
count(distinct customerID) as unique_customers from churn;
alter table churn rename column ï»¿customerID to CustomerID;
select version();
show tables;
alter table churn rename to telco_churn;
select count(*) as missing_charges from churn 
where totalcharges is null;
select  churn,
count(*) as customer_count from telco_churn
group by churn;
 
/* find churn rate */
select churn, count(*) as customer_count,
Round (count(*)*100.0/ (select count(*) from telco_churn),2) as percentage
from telco_churn
group by churn;

/* total customers by contract type */
select contract, count(*) as total_costomer from telco_churn 
group by Contract;

/* total churned customers by contract type*/
select contract, count(*) as total_costomer from telco_churn
where churn="Yes"
group by contract;

/* churn rate by contract type */
select contract, count(*) as total_customers,
sum( case when churn='yes' then 1 else 0 end) as churned_cutomers,
round(sum(case when churn='yes' then 1 else 0 end)*100.0/count(*),2) as percentage
from telco_churn
group by Contract;
/* OR */
SELECT
    t1.Contract,
    COUNT(*) AS Total_Customers,

    (
        SELECT COUNT(*)
        FROM telco_churn AS t2
        WHERE t2.Contract = t1.Contract
          AND t2.Churn = 'Yes'
    ) AS Churned_Customers,

    ROUND(
        (
            SELECT COUNT(*)
            FROM telco_churn AS t2
            WHERE t2.Contract = t1.Contract
              AND t2.Churn = 'Yes'
        ) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate

FROM telco_churn AS t1
GROUP BY t1.Contract;

SELECT
    customerID,
    Churn,
    CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END AS Churn_Flag
FROM telco_churn
LIMIT 10;

/* churt rte by tenure gp */
select tenuregp, count(*) as total_customers,
sum(case when churn='yes' then 1 else 0 end) as churned_customers,
round(sum(case when churn='yes' then 1 else 0 end)*100.0/count(*),2) as percentage
from telco_churn
group  by tenuregp;

/* churn by payment */
select PaymentMethod, count(*) as total_customers,
sum(case when churn='yes' then 1 else 0 end) as churned_customers,
round(sum(case when churn='yes' then 1 else 0 end)*100.0/count(*),2) as percentage
from telco_churn
group  by PaymentMethod;

/* churn by internet service */
select InternetService, count(*) as total_customers,
sum(case when churn='yes' then 1 else 0 end) as churned_customers,
round(sum(case when churn='yes' then 1 else 0 end)*100.0/count(*),2) as percentage
from telco_churn
group  by InternetService;

/* FINANCIAL ANALYSIS */
/* How much monthly revenue is associated with churned customers? */
select churn, count(*) as total_customers,
round(sum(monthlycharges),2) as total_monthly_charge,
round(avg(monthlycharges),2) as avg_monthly_charge
from telco_churn
group by churn;

/*churn by contract & tenure */
SELECT
    tenuregp,
    Contract, COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Churn_Rate
FROM telco_churn
GROUP BY tenuregp, Contract
ORDER BY tenuregp, Contract;

/* : Are customers without technical support or online security more likely to leave */
SELECT
    TechSupport,COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Churn_Rate
FROM telco_churn
GROUP BY TechSupport;

SELECT
    OnlineSecurity,COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Churn_Rate
FROM telco_churn
GROUP BY OnlineSecurity;
/* Our analysis found that customers without technical support had a churn rate of 41.64%, compared with 15.17% for customers with technical support. Similarly, customers without online security had a churn rate of 41.77%. These findings suggest that additional service offerings may be associated with better customer retention. */


/* Which combination of customer characteristics has the highest churn rate? (contract, tenure, technical support) */
SELECT
    tenuregp,
    Contract,
    TechSupport,COUNT(*) AS Total_Customers,
SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS Churned_Customers,
ROUND(
        SUM(CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Rate
FROM telco_churn
GROUP BY
    tenuregp,
    Contract,
    TechSupport
HAVING COUNT(*) >= 30
ORDER BY Churn_Rate DESC;
 /* Highest-risk segment
New customers + Month-to-month contract + No technical support
61.04%
Churn rate */

/* Customer risk by service combinations */
SELECT
    InternetService,
    TechSupport,
    COUNT(*) AS Total_Customers,

    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS Churned_Customers,

    ROUND(
        SUM(CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Rate

FROM telco_churn

GROUP BY InternetService, TechSupport

HAVING COUNT(*) >= 30

ORDER BY Churn_Rate DESC;
/* During my customer churn analysis, I compared Internet Service and Online Security with customer churn. I observed that Fiber optic customers without Online Security had the highest churn rate at approximately 33%. Customers with Online Security showed lower churn rates. Based on this observation, I recommended investigating service bundles and targeted retention strategies.  */
 
 /* calculate the churn rate for each TechSupport category */
SELECT
    TechSupport,
    Churn,
    COUNT(*) AS Customer_Count
FROM telco_churn
GROUP BY
    TechSupport,
    Churn
ORDER BY
    TechSupport,
    Churn;
    
    
SELECT
    TechSupport,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS Churn_Rate
FROM telco_churn
GROUP BY TechSupport;

/* Multiple services analysis
Let's analyse whether customers using multiple additional services are more likely to stay.

Our next business question:

Does the number of additional services used by a customer relate to churn? */

SELECT
    OnlineBackup,
    Churn,
    COUNT(*) AS Customer_Count
FROM telco_churn
GROUP BY OnlineBackup, Churn
ORDER BY OnlineBackup, Churn;


SELECT
    DeviceProtection,
    Churn,
    COUNT(*) AS Customer_Count
FROM telco_churn
GROUP BY
    DeviceProtection,
    Churn
ORDER BY
    DeviceProtection,
    Churn;

#Pricing analysis
#Step 1: Compare average and median MonthlyCharges
#Practical 1 – Find median MonthlyCharges by Churn
WITH ranked_charges AS (
    SELECT
        Churn,
        MonthlyCharges,
        ROW_NUMBER() OVER (
            PARTITION BY Churn
            ORDER BY MonthlyCharges
        ) AS rn,
        COUNT(*) OVER (
            PARTITION BY Churn
        ) AS total_count
    FROM telco_churn
)
SELECT
    Churn,
    ROUND(
        AVG(
            CASE
                WHEN rn IN (
                    FLOOR((total_count + 1) / 2),
                    CEIL((total_count + 1) / 2)
                )
                THEN MonthlyCharges
            END
        ), 2
    ) AS Median_MonthlyCharges
FROM ranked_charges
GROUP BY Churn;

#Analyse churn across pricing groups
#Now we'll find out which monthly charge range has the highest churn rate.
SELECT
    CASE
        WHEN MonthlyCharges < 35 THEN 'Low'
        WHEN MonthlyCharges <= 70 THEN 'Medium'
        ELSE 'High'
    END AS Pricing_Group,

    COUNT(*) AS Total_Customers,

    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS Churned_Customers,

    ROUND(
        SUM(CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate

FROM telco_churn
GROUP BY Pricing_Group
ORDER BY
    CASE Pricing_Group
        WHEN 'Low' THEN 1
        WHEN 'Medium' THEN 2
        WHEN 'High' THEN 3
    END;
    
    #Analyse pricing combined with contract type
#Now we need to investigate an important question:

#Are high monthly charges associated with churn across all contract types, or is the pattern different depending on the contract?
SELECT
    Contract,

    CASE
        WHEN MonthlyCharges < 35 THEN 'Low'
        WHEN MonthlyCharges < 70 THEN 'Medium'
        ELSE 'High'
    END AS Pricing_Group,

    COUNT(*) AS Total_Customers,

    SUM(
        CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END
    ) AS Churned_Customers,

    ROUND(
        SUM(
            CASE
                WHEN Churn = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate

FROM telco_churn

GROUP BY
    Contract,
    Pricing_Group

ORDER BY
    CASE Contract
        WHEN 'Month-to-month' THEN 1
        WHEN 'One year' THEN 2
        WHEN 'Two year' THEN 3
    END,
    CASE Pricing_Group
        WHEN 'Low' THEN 1
        WHEN 'Medium' THEN 2
        WHEN 'High' THEN 3
    END;
    
    #Pricing × Internet Service analysis
    SELECT
    InternetService,

    CASE
        WHEN MonthlyCharges < 35 THEN 'Low'
        WHEN MonthlyCharges < 70 THEN 'Medium'
        ELSE 'High'
    END AS Pricing_Group,

    COUNT(*) AS Total_Customers,

    SUM(
        CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END
    ) AS Churned_Customers,

    ROUND(
        SUM(
            CASE
                WHEN Churn = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate

FROM telco_churn

GROUP BY
    InternetService,
    Pricing_Group

ORDER BY
    InternetService,
    CASE Pricing_Group
        WHEN 'Low' THEN 1
        WHEN 'Medium' THEN 2
        WHEN 'High' THEN 3
    END;
    
    #Pricing × Tenure analysis
    SELECT
    CASE
        WHEN tenure <= 12 THEN '0-1 yr'
        WHEN tenure <= 24 THEN '1-2 yr'
        WHEN tenure <= 36 THEN '2-3 yr'
        ELSE '4+ yr'
    END AS Tenure_Group,

    CASE
        WHEN MonthlyCharges < 35 THEN 'Low'
        WHEN MonthlyCharges < 70 THEN 'Medium'
        ELSE 'High'
    END AS Pricing_Group,

    COUNT(*) AS Total_Customers,

    SUM(
        CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END
    ) AS Churned_Customers,

    ROUND(
        SUM(
            CASE
                WHEN Churn = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate

FROM telco_churn

GROUP BY
    Tenure_Group,
    Pricing_Group

ORDER BY
    CASE Tenure_Group
        WHEN '0-1 yr' THEN 1
        WHEN '1-2 yr' THEN 2
        WHEN '2-3 yr' THEN 3
        WHEN '4+ yr' THEN 4
    END,
    CASE Pricing_Group
        WHEN 'Low' THEN 1
        WHEN 'Medium' THEN 2
        WHEN 'High' THEN 3
    END;

#mportant validation before dashboard creation
SELECT
    CASE
        WHEN tenure <= 12 THEN '0-1 yr'
        WHEN tenure <= 24 THEN '1-2 yr'
        WHEN tenure <= 36 THEN '2-3 yr'
        WHEN tenure <= 48 THEN '3-4 yr'
        ELSE '4+ yr'
    END AS Tenure_Group,
    COUNT(*) AS Total_Customers
FROM telco_churn
GROUP BY Tenure_Group
ORDER BY
    CASE Tenure_Group
        WHEN '0-1 yr' THEN 1
        WHEN '1-2 yr' THEN 2
        WHEN '2-3 yr' THEN 3
        WHEN '3-4 yr' THEN 4
        WHEN '4+ yr' THEN 5
    END;

#Validate churn totals across tenure groups
SELECT
    CASE
        WHEN tenure <= 12 THEN '0-1 yr'
        WHEN tenure <= 24 THEN '1-2 yr'
        WHEN tenure <= 36 THEN '2-3 yr'
        WHEN tenure <= 48 THEN '3-4 yr'
        ELSE '4+ yr'
    END AS Tenure_Group,

    COUNT(*) AS Total_Customers,

    SUM(
        CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END
    ) AS Churned_Customers,

    ROUND(
        SUM(
            CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END
        ) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate

FROM telco_churn
GROUP BY Tenure_Group
ORDER BY
    CASE Tenure_Group
        WHEN '0-1 yr' THEN 1
        WHEN '1-2 yr' THEN 2
        WHEN '2-3 yr' THEN 3
        WHEN '3-4 yr' THEN 4
        WHEN '4+ yr' THEN 5
    END;
    
    #alidate payment method analysis
    SELECT
    PaymentMethod,
    COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS Churned_Customers,
    ROUND(
        SUM(CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate
FROM telco_churn
GROUP BY PaymentMethod
ORDER BY Churn_Rate DESC;

