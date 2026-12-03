USE nomina;
DELIMITER %%
DROP FUNCTION IF EXISTS `nomina`.`fx_bonos_mes`%%
/* Add or remove function parameters as needed. */
CREATE FUNCTION `nomina`.`fx_bonos_mes`(mes INTEGER, f_nac DATE, f_contrato DATE, sueldo DECIMAL(10,2))
RETURNS DECIMAL(10,2)
SQL SECURITY DEFINER
DETERMINISTIC
BEGIN
    DECLARE bono DECIMAL(10,2) DEFAULT 0.00;
    IF MONTH(f_nac) = mes THEN
        SET bono = bono + 500;
    END IF;
    IF MONTH(f_contrato) = mes THEN
        SET bono = bono + (sueldo*0.1);
    END IF;
    return bono;
END%%
DELIMITER ;

-- Datos de Prueba Inicial
SELECT `nomina`.`fx_bonos_mes`(11, '2000/11/02','2026/01/02',1200.00);
SELECT `nomina`.`fx_bonos_mes`(11, '2000/05/02','2026/11/02',1200.00);
SELECT `nomina`.`fx_bonos_mes`(11, '2000/11/02','2026/11/02',1200.00);

SET @mes = 12; -- sólo cambiar el mes para ver otros datos
SELECT 
  nombre,
  apellido,
  @mes AS mes,
  fecha_nacimiento,
  fecha_contrato,
  sueldo,
  fx_bonos_mes(@mes, fecha_nacimiento, fecha_contrato, sueldo) AS bono
FROM 
  empleado
WHERE 
   MONTH(fecha_nacimiento) = @mes OR
   MONTH(fecha_contrato) = @mes;
