-- inserção de valores
USE `insight_places`;
DROP procedure IF EXISTS `insight_places`.`novaReserva_2`;
DELIMITER $$
USE `insight_places`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `novaReserva2`()
BEGIN
	DECLARE vReserva VARCHAR(10) DEFAULT 10001;
    DECLARE vCliente VARCHAR(10) DEFAULT 1002;
    DECLARE vHospedagem VARCHAR(10) DEFAULT 8635;
    DECLARE vDataInicio DATE DEFAULT '2023-03-01';
	DECLARE vDataFinal DATE DEFAULT '2023-03-05';
    DECLARE VPrecoTotal DECIMAL (10,2) DEFAULT 550.23;
    SELECT vReserva, vCliente, vHospedagem, vDataInicio, 
    vDataFinal, vPrecoTotal;
    INSERT INTO reservas VALUES 
    (vReserva, vCliente, vHospedagem, vDataInicio,
    vDataFinal, vPrecoTotal);
END$$
DELIMITER ;

SELECT * FROM reservas WHERE reserva_id = '10001';
CALL novaReserva2;