<!-- generado por generar_diccionario_interactivo.js -->
# Tabla `tbd_return_items`

Fuente: `Respaldo_240558_actual_20261202.sql`, líneas 3129–3136. SHA-256: `aa3c6ed66bbc3885985b1f3d1f1f1fb0a47fae40a143a14c8a947cc5c8b951b5`.
## Para qué sirve

Detalla los renglones y cantidades que forman parte de una reclamación o devolución, junto con notas sobre la condición recibida. Se complementa con tb_returns y tbd_order_items.

Los datos siguientes transcriben propiedades visibles en el DDL del respaldo; no asignan semántica funcional no declarada.

## Resumen DDL

- Columnas: 5.
- Filas encontradas en sentencias INSERT de este respaldo: 1.
- Claves primarias / índices: 1.
- Claves foráneas: 0.
- Restricciones CHECK: 0.
- Opciones de tabla tal como aparecen junto al DDL: `ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci`.

## Columnas

| # | Columna | Para qué sirve | Tipo SQL | Nulo | Predeterminado | Claves | Comentario DDL | Definición SQL |
|---:|---|---|---|:---:|---|---|---|---|
| 1 | `id` | Identificador único del registro. | `int` | No | `—` | PK; PRIMARY (id) | — | `&#96;id&#96; int NOT NULL AUTO_INCREMENT` |
| 2 | `return_id` | Identificador de la reclamación relacionada. | `int` | No | `—` | — | — | `&#96;return_id&#96; int NOT NULL` |
| 3 | `order_item_id` | Identificador del artículo original del pedido. | `int` | No | `—` | — | — | `&#96;order_item_id&#96; int NOT NULL` |
| 4 | `quantity` | Número de unidades del artículo, reclamación o cancelación. | `int` | No | `—` | — | — | `&#96;quantity&#96; int NOT NULL` |
| 5 | `condition_notes` | Descripción del estado físico en que llegó el producto. | `text` | Sí | `—` | — | — | `&#96;condition_notes&#96; text` |

## Claves primarias e índices

- `PRIMARY` (PRIMARY, UNIQUE): `id`. DDL: `PRIMARY KEY (&#96;id&#96;)`

## Claves foráneas

- No se encontraron claves foráneas en el DDL.

## Restricciones CHECK

- No se encontraron restricciones CHECK separadas en el DDL.

## Definición SQL de la tabla

```sql
CREATE TABLE `tbd_return_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `return_id` int NOT NULL,
  `order_item_id` int NOT NULL,
  `quantity` int NOT NULL,
  `condition_notes` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
```
