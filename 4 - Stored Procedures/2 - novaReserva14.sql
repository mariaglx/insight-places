-- calculo de id para reservas de forma automatica com mudança de tipo de dado (string para int)

SELECT reserva_id, CAST(reserva_id AS UNSIGNED) FROM reservas;
SELECT MAX(reserva_id), MAX(CAST(reserva_id AS UNSIGNED)) FROM reservas;
SELECT MAX(CAST(reserva_id AS UNSIGNED)) + 1 FROM reservas;
SELECT CAST(MAX(CAST(reserva_id AS UNSIGNED)) + 1 AS CHAR)FROM reservas;

-- função com as
USE `insight_places`;
DROP procedure IF EXISTS `insight_places`.`novaReserva14`;
DELIMITER $$
USE `insight_places`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `novaReserva14`
(vClienteNome VARCHAR(150),vHospedagem VARCHAR(10),vDataInicio DATE, vDias INT,
 vPrecoUnitario DECIMAL (10,2))
BEGIN
	DECLARE vReserva VARCHAR(10);
	DECLARE vCliente VARCHAR(10);
	DECLARE vDataFinal DATE;
    DECLARE vNumCliente INT;
    DECLARE vPrecoTotal DECIMAL(10,2);
    DECLARE vMensagem VARCHAR(100);
    DECLARE EXIT HANDLER FOR 1452
    BEGIN
		SET vMensagem = 'Problema de chave estrangeira associado a alguma entidade da base.';
		SELECT vMensagem;
	END;
    SET vNumCliente = (SELECT COUNT(*) FROM clientes WHERE 
    nome = vClienteNome);
    CASE 
    WHEN vNumCliente = 0 THEN 
		SET vMensagem = 'Este cliente não pode ser usado para incluir a reserva porque não existe.';
		SELECT vMensagem;
	WHEN vNumCliente = 1 THEN 
		SELECT CAST(MAX(CAST(reserva_id AS UNSIGNED)) + 1 AS CHAR)INTO vReserva FROM reservas;
		CALL calculaDataFinal(vDataInicio, vDataFinal, vDias);
		SET vPrecoTotal = vDias * vPrecoUnitario;
		SELECT cliente_id INTO vCliente FROM clientes WHERE nome = vClienteNome;
		INSERT INTO reservas VALUES (vReserva, vCliente, vHospedagem, vDataInicio,
		vDataFinal, vPrecoTotal);
		SET vMensagem = CONCAT('Reserva incluida na base de dados com sucesso. - ID', vReserva);
		SELECT vMensagem;
    WHEN vNumCliente > 1 THEN 
		SET vMensagem = 'Este cliente não pode ser usado para incluir a reserva pelo nome';
		SELECT vMensagem;
    END CASE;
END$$
DELIMITER ;

CALL novaReserva14('Lívia Fogaça','8635','2023-04-15',5,65);