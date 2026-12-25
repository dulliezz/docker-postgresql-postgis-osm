SELECT
    category.name,
    COUNT(rental.rental_id) AS sum_rental,
    SUM(payment.amount) AS sum_amount
FROM
    film
INNER JOIN
    film_category ON film.film_id = film_category.film_id

    INNER JOIN
        category ON film_category.category_id = category.category_id

INNER JOIN
    inventory ON film.film_id = inventory.film_id

INNER JOIN
    rental ON inventory.inventory_id = rental.inventory_id

    INNER JOIN
        payment ON rental.rental_id = payment.rental_id

GROUP BY category.name

ORDER BY COUNT(rental.rental_id) DESC;