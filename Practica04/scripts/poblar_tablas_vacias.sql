-- Agrega datos de prueba coherentes a las tres tablas vacias del respaldo.
-- Dirigido a db_test; no crea ni elimina tablas y se puede ejecutar varias veces.
-- Ejecutar con una cuenta autorizada en una copia/base local de pruebas.

USE `db_test`;

START TRANSACTION;

-- Catalogo auxiliar heredado: se mantiene separado del catalogo vigente.
INSERT INTO `tbc_payment_methods_types_res` (`name`, `description`, `is_active`)
SELECT seed.`name`, seed.`description`, 1
FROM (
  SELECT 'Tarjeta de debito' AS `name`,
         'Tarjeta de debito simulada para pruebas de Practica 04.' AS `description`
  UNION ALL
  SELECT 'Tarjeta de credito',
         'Tarjeta de credito simulada para pruebas de Practica 04.'
  UNION ALL
  SELECT 'Billetera digital Spin',
         'Billetera digital simulada para pruebas de Practica 04.'
  UNION ALL
  SELECT 'Transferencia SPEI',
         'Cuenta y transferencia SPEI simuladas para pruebas de Practica 04.'
  UNION ALL
  SELECT 'Cupon de regalo',
         'Cupon con saldo simulado para pruebas de Practica 04.'
) AS seed
WHERE NOT EXISTS (
  SELECT 1
  FROM `tbc_payment_methods_types_res` current_type
  WHERE current_type.`name` = seed.`name`
);

-- Proyeccion compatible con el esquema legado de los pedidos entregados.
-- La fuente de verdad del flujo actual continua siendo tb_buyer_orders.
INSERT INTO `tbd_orders` (
  `key`, `total_products`, `total_cost`, `status_string`, `status`,
  `creation_date`, `last_update`, `User_ID`
)
SELECT CONCAT('PR04-LEGACY-ORDER-', bo.`ID`), bo.`total_products`,
       ROUND(bo.`total_cost`, 3), 'Delivered', COALESCE(bo.`status`, b'1'),
       bo.`creation_date`, bo.`last_update`, CAST(bo.`user_ID` AS CHAR)
FROM `tb_buyer_orders` bo
WHERE bo.`status_string` = 'Delivered'
  AND NOT EXISTS (
    SELECT 1
    FROM `tbd_orders` legacy_order
    WHERE legacy_order.`key` = CONCAT('PR04-LEGACY-ORDER-', bo.`ID`)
  );

-- Agrega un producto de un pedido entregado a la lista de deseos de prueba.
-- Ambas referencias se obtienen de relaciones existentes para respetar las FK.
INSERT IGNORE INTO `tbd_wishlist_products` (`user_ID`, `product_ID`)
SELECT bo.`user_ID`, offer.`product_ID`
FROM `tb_buyer_orders` bo
JOIN `tb_seller_orders` seller_order ON seller_order.`order_ID` = bo.`ID`
JOIN `tbd_order_items` order_item
  ON order_item.`seller_order_ID` = seller_order.`ID`
JOIN `tbd_users_offer_products` offer
  ON offer.`product_offer_ID` = order_item.`product_offer_ID`
WHERE bo.`status_string` = 'Delivered'
ORDER BY bo.`ID`, order_item.`ID`
LIMIT 1;

COMMIT;

-- Confirma que las tres tablas tengan registros despues de la migracion.
SELECT 'tbc_payment_methods_types_res' AS `tabla`, COUNT(*) AS `filas`
FROM `tbc_payment_methods_types_res`
UNION ALL
SELECT 'tbd_orders', COUNT(*) FROM `tbd_orders`
UNION ALL
SELECT 'tbd_wishlist_products', COUNT(*) FROM `tbd_wishlist_products`;
