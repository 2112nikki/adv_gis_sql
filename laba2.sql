SELECT
p.pin,
p.acres_poly,
p.use1_desc,
s.sale_date,
s.sale_value,
p.shape
FROM
p.parcels_core
LEFT JOIN
s.parcel_sales
ON s.pin = p.pin
WHERE
s.sale_value > 300000 AND p.acres_poly < 1
