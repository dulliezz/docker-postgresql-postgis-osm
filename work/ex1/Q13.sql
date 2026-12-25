SELECT store.store_id, address.address FROM store
INNER JOIN
    address ON store.address_id = address.address_id;