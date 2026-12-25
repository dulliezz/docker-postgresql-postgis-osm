SELECT
    country.country,
    COUNT(DISTINCT customer.customer_id) AS sum_customer,
    SUM(payment.amount) AS sum_amount

FROM 
    payment

INNER JOIN
    customer ON payment.customer_id = customer.customer_id

INNER JOIN
    address ON customer.address_id = address.address_id

INNER JOIN
    city ON address.city_id = city.city_id

INNER JOIN
    country ON city.country_id = country.country_id

GROUP BY
    country.country

ORDER BY
    country.country ASC;