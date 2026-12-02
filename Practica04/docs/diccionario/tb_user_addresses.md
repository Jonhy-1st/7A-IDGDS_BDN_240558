<!-- generado por generar_diccionario_interactivo.js -->
# Tabla `tb_user_addresses`

Fuente: `Respaldo_240558_actual_20261202.sql`, líneas 1686–1705. SHA-256: `aa3c6ed66bbc3885985b1f3d1f1f1fb0a47fae40a143a14c8a947cc5c8b951b5`.
## Para qué sirve

Guarda los domicilios de entrega de cada cuenta, con etiqueta, destinatario, teléfono e instrucciones. Los envíos apuntan aquí cuando se entregan en domicilio.

Los datos siguientes transcriben propiedades visibles en el DDL del respaldo; no asignan semántica funcional no declarada.

## Resumen DDL

- Columnas: 12.
- Filas encontradas en sentencias INSERT de este respaldo: 7.
- Claves primarias / índices: 2.
- Claves foráneas: 1.
- Restricciones CHECK: 3.
- Opciones de tabla tal como aparecen junto al DDL: `ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci`.

## Columnas

| # | Columna | Para qué sirve | Tipo SQL | Nulo | Predeterminado | Claves | Comentario DDL | Definición SQL |
|---:|---|---|---|:---:|---|---|---|---|
| 1 | `ID` | Identificador único del registro. | `bigint unsigned` | No | `—` | PK; PRIMARY (ID) | — | `&#96;ID&#96; bigint unsigned NOT NULL AUTO_INCREMENT` |
| 2 | `user_ID` | Identificador de la cuenta relacionada. user_ID enlaza con tb_users.ID. | `int` | No | `—` | índice; FK; fk_addresses_users → tb_users(ID); idx_user_addresses (user_ID) | — | `&#96;user_ID&#96; int NOT NULL` |
| 3 | `address_label` | Etiqueta que permite reconocer el domicilio, por ejemplo Casa o Trabajo. | `varchar(100)` | No | `—` | — | — | `&#96;address_label&#96; varchar(100) NOT NULL` |
| 4 | `recipient_name` | Nombre de quien recibirá el paquete. | `varchar(150)` | Sí | `NULL` | — | — | `&#96;recipient_name&#96; varchar(150) DEFAULT NULL` |
| 5 | `recipient_phone` | Teléfono de quien recibirá el paquete. | `varchar(25)` | Sí | `NULL` | — | — | `&#96;recipient_phone&#96; varchar(25) DEFAULT NULL` |
| 6 | `delivery_instructions` | Indicaciones para entregar el paquete. | `varchar(500)` | Sí | `NULL` | — | — | `&#96;delivery_instructions&#96; varchar(500) DEFAULT NULL` |
| 7 | `latitude` | Coordenada geográfica de latitud del domicilio. | `decimal(10,7)` | Sí | `NULL` | — | — | `&#96;latitude&#96; decimal(10,7) DEFAULT NULL` |
| 8 | `longitude` | Coordenada geográfica de longitud del domicilio. | `decimal(10,7)` | Sí | `NULL` | — | — | `&#96;longitude&#96; decimal(10,7) DEFAULT NULL` |
| 9 | `is_default` | Indica si este es el domicilio o instrumento predeterminado. | `tinyint(1)` | No | `'0'` | — | — | `&#96;is_default&#96; tinyint(1) NOT NULL DEFAULT '0'` |
| 10 | `status` | Indica si el registro está habilitado o activo. | `bit(1)` | No | `b` | — | — | `&#96;status&#96; bit(1) NOT NULL DEFAULT b'1'` |
| 11 | `creation_date` | Fecha y hora de creación del registro. | `datetime` | No | `CURRENT_TIMESTAMP` | — | — | `&#96;creation_date&#96; datetime NOT NULL DEFAULT CURRENT_TIMESTAMP` |
| 12 | `last_update` | Fecha y hora de la última modificación. | `datetime` | Sí | `NULL` | — | — | `&#96;last_update&#96; datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP` |

## Claves primarias e índices

- `PRIMARY` (PRIMARY, UNIQUE): `ID`. DDL: `PRIMARY KEY (&#96;ID&#96;)`
- `idx_user_addresses` (INDEX): `user_ID`. DDL: `KEY &#96;idx_user_addresses&#96; (&#96;user_ID&#96;)`

## Claves foráneas

- `fk_addresses_users`: (user_ID) → `tb_users(ID)`; ON DELETE (no especificado en DDL); ON UPDATE (no especificado en DDL). DDL: `CONSTRAINT &#96;fk_addresses_users&#96; FOREIGN KEY (&#96;user_ID&#96;) REFERENCES &#96;tb_users&#96; (&#96;ID&#96;)`

## Restricciones CHECK

- `CONSTRAINT &#96;chk_coordinates&#96; CHECK ((((&#96;latitude&#96; is null) and (&#96;longitude&#96; is null)) or ((&#96;latitude&#96; is not null) and (&#96;longitude&#96; is not null))))`
- `CONSTRAINT &#96;chk_latitude&#96; CHECK ((&#96;latitude&#96; between -(90) and 90))`
- `CONSTRAINT &#96;chk_longitude&#96; CHECK ((&#96;longitude&#96; between -(180) and 180))`

## Definición SQL de la tabla

```sql
CREATE TABLE `tb_user_addresses` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_ID` int NOT NULL,
  `address_label` varchar(100) NOT NULL,
  `recipient_name` varchar(150) DEFAULT NULL,
  `recipient_phone` varchar(25) DEFAULT NULL,
  `delivery_instructions` varchar(500) DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `status` bit(1) NOT NULL DEFAULT b'1',
  `creation_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `last_update` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`),
  KEY `idx_user_addresses` (`user_ID`),
  CONSTRAINT `fk_addresses_users` FOREIGN KEY (`user_ID`) REFERENCES `tb_users` (`ID`),
  CONSTRAINT `chk_coordinates` CHECK ((((`latitude` is null) and (`longitude` is null)) or ((`latitude` is not null) and (`longitude` is not null)))),
  CONSTRAINT `chk_latitude` CHECK ((`latitude` between -(90) and 90)),
  CONSTRAINT `chk_longitude` CHECK ((`longitude` between -(180) and 180))
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
```
