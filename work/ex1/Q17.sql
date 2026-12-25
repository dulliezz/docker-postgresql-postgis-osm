SELECT
    category.name AS category_name,
    DATE_PART('day', JUSTIFY_INTERVAL(AVG(rental.return_date - rental.rental_date))) AS avg_rental_days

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

GROUP BY category.name