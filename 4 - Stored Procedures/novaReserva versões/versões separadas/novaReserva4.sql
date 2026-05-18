-- calculos de diferença e valor total, atribuindo a novas variáveis
USE `insight_places`;
DROP procedure IF EXISTS `insight_places`.`novaReserva4`;
DELIMITER $$
USE `insight_places`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `novaReserva4`
(vReserva VARCHAR(10),vCliente VARCHAR(10),
vHospedagem VARCHAR(10),vDataInicio DATE, vDataFinal DATE,
 vPrecoUnitario DECIMAL (10,2))
BEGIN
	DECLARE vDias INT DEFAULT 0;
    DECLARE vPrecoTotal DECIMAL(10,2);
    SET vDias = (SELECT DATEDIFF (vDataFinal, vDataInicio));
	SET vPrecoTotal = vDias * vPrecoUnitario;
    INSERT INTO reservas VALUES 
    (vReserva, vCliente, vHospedagem, vDataInicio,
    vDataFinal, vPrecoTotal);
END$$
DELIMITER ;

CALL novaReserva4('10004','1005','8635','2023-03-13',
'2023-03-16',50);

SELECT * FROM reservas WHERE reserva_id = '10004';