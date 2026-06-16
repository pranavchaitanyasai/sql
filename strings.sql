use nc;
select *from telcocustomerchurn;
-- concate
SELECT CONCAT(gender,' - ',Contract) AS customer_contract
FROM telcocustomerchurn;
-- trim concate
SELECT trim(CONCAT(gender,' - ',Contract)) AS customer_contract
FROM telcocustomerchurn;
-- substring
select customerID,
substring(customerID,1,5) as short_id
from telcocustomerchurn;
-- substring left
SELECT customerID,
LEFT(customerID,4) AS first_four
FROM telcocustomerchurn;
-- substring right
SELECT customerID,
RIGHT(customerID,4) AS last_four
FROM telcocustomerchurn;
-- upper
select customerID,
upper(PaymentMethod)as payment_method
from telcocustomerchurn;
-- lower case
select customerID,
lower(PaymentMethod)as payment_method
from telcocustomerchurn;
-- length
select customerID,
length(customerID)as length_ID
from telcocustomerchurn;
USE joints;
select * from myntra_dataset;
