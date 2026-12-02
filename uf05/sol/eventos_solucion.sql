-- 1. Comprobar y activar Event Scheduler
SHOW GLOBAL VARIABLES LIKE 'event_scheduler';
SET GLOBAL event_scheduler = ON;

-- 2. Evento único con conservación tras ejecutarse
CREATE EVENT activar_oferta_flash
ON SCHEDULE AT NOW() + INTERVAL 2 MINUTE
ON COMPLETION PRESERVE
DO
  UPDATE productos
  SET en_oferta = TRUE
  WHERE precio > 50.00;

-- 3. Evento recurrente con STARTS e INTERVAL
CREATE EVENT limpiar_auditoria_antigua
ON SCHEDULE EVERY 1 DAY
  STARTS CONCAT(CURDATE() + INTERVAL 1 DAY, ' 02:00:00')
DO
  DELETE FROM registros_auditoria
  WHERE fecha_registro < DATE_SUB(NOW(), INTERVAL 30 DAY);

-- 4. Evento recurrente con STARTS y ENDS
CREATE EVENT depurar_carritos_campana
ON SCHEDULE EVERY 6 HOUR
  STARTS NOW() + INTERVAL 1 HOUR
  ENDS NOW() + INTERVAL 1 HOUR + INTERVAL 7 DAY
DO
  DELETE FROM carritos_abandonados
  WHERE fecha_creacion < DATE_SUB(NOW(), INTERVAL 7 DAY);

-- 5. Listar eventos y consultar INFORMATION_SCHEMA
SHOW EVENTS;

SELECT
    EVENT_NAME,
    STATUS,
    EVENT_TYPE,
    EVENT_DEFINITION,
    STARTS,
    ENDS
FROM INFORMATION_SCHEMA.EVENTS
WHERE EVENT_SCHEMA = 'tienda_eventos';

-- 6. Deshabilitar y eliminar eventos
ALTER EVENT limpiar_auditoria_antigua DISABLE;
DROP EVENT IF EXISTS depurar_carritos_campana;