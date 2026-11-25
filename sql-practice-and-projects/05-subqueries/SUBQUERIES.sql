-- PLEASE NOTE THE DATASET PRACTISED ON IS THE PUBLIC CLASSICMODELS DATASET
use classicmodels;



-- DISPLAYS PRODUCTS WHOSE BUYPRICES ARE ABOVE AVARAGE
SELECT 
    productcode, productname, productline, buyprice
FROM
    products
WHERE
    buyprice > (SELECT 
            AVG(buyprice)
        FROM
            products)
ORDER BY buyprice DESC;


-- DISPLAYS CUSTOMERS WHO HAVEN'T MADE ANY ORDERS
SELECT 
    customername
FROM
    customers
WHERE
    customernumber NOT IN (SELECT 
            customernumber
        FROM
            orders);

-- DISPLAYS CUSTOMERS WHO HAVE MADE ORDERS --
SELECT 
    customername
FROM
    customers
WHERE
    customernumber IN (SELECT 
            customernumber
        FROM
            orders);
