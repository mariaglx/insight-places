-- declarando as variáveis dentro dos parâmetros
USE `insight_places`;
DROP procedure IF EXISTS `insight_places`.`novaReserva3`;
DELIMITER $$
USE `insight_places`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `novaReserva3`
(vReserva VARCHAR(10),vCliente VARCHAR(10),
vHospedagem VARCHAR(10),vDataInicio DATE, vDataFinal DATE,
 vPrecoTotal DECIMAL (10,2))
BEGIN
    INSERT INTO reservas VALUES 
    (vReserva, vCliente, vHospedagem, vDataInicio,
    vDataFinal, vPrecoTotal);
END$$
DELIMITER ;

CALL novaReserva3('10002','1003','8635','2023-03-06',
'2023-03-10',600);
SELECT * FROM reservas WHERE reserva_id = '10002';

CALL novaReserva3('10003','1004','8635', '2023-03-11', '2023-03-14',435);
SELECT * FROM reservas WHERE reserva_id IN ('10002','10003');