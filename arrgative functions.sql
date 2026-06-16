use joints;
select *from myntra_dataset;
-- count and group by
SELECT brand_name, AVG(price) AS average_price
FROM myntra_dataset
GROUP BY brand_name;
-- sum
SELECT SUM(price) AS total_price
FROM myntra_dataset;
-- min
SELECT MIN(price) AS lowest_price
FROM myntra_dataset;
-- max
SELECT MAX(price) AS highest_price
FROM myntra_dataset;
-- avg
SELECT AVG(price) AS average_price
FROM myntra_dataset;
-- rount avg
SELECT round(AVG(price),2) AS average_price
FROM myntra_dataset;