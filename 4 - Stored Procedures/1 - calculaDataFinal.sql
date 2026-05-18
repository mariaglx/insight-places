-- cálculo de data final apenas contando dias uteis 
USE `insight_places`;
DROP procedure IF EXISTS `insight_places`.`calculaDataFinal`;
DELIMITER $$
USE `insight_places`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `calculaDataFinal`(vDataInicio DATE, INOUT vDataFinal DATE, vDias INT)
BEGIN
	DECLARE vContador INT;
	DECLARE vDiaSemana INT;
	SET vContador = 1;
	SET vDataFinal = vDataInicio;
	WHILE vContador < vDias DO
		SET vDiaSemana = (SELECT DAYOFWEEK(STR_TO_DATE(vDataFinal, '%Y-%m-%d')));
		IF (vDiaSemana <> 7 AND vDiaSemana <> 1) THEN -- sabado e domingo não conta diaria
			SET vContador = vContador + 1;
		END IF;
		SET vDataFInal = (SELECT vDataFinal + INTERVAL 1 DAY);
	END WHILE;
END$$
DELIMITER ;