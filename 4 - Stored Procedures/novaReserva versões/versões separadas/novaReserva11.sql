-- SELECT '2023-01-01' + INTERVAL 5 DAY AS dataFinal;

USE `insight_places`;
DROP procedure IF EXISTS `insight_places`.`novaReserva11`;
DELIMITER $$
USE `insight_places`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `novaReserva11`
(vReserva VARCHAR(10), vClienteNome VARCHAR(150),
vHospedagem VARCHAR(10),vDataInicio DATE, vDias INT,
 vPrecoUnitario DECIMAL (10,2))
BEGIN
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
		SET vDataFinal = (SELECT vDataInicio + INTERVAL vDias DAY);
        SET vPrecoTotal = vDias * vPrecoUnitario;
		SELECT cliente_id INTO vCliente FROM clientes WHERE nome = vClienteNome;
		INSERT INTO reservas VALUES (vReserva, vCliente, vHospedagem, vDataInicio,
		vDataFinal, vPrecoTotal);
		SET vMensagem = 'Reserva incluida na base de dados com sucesso.';
		SELECT vMensagem;
    WHEN vNumCliente > 1 THEN 
		SET vMensagem = 'Este cliente não pode ser usado para incluir a reserva pelo nome';
		SELECT vMensagem;
    END CASE;
END$$
DELIMITER ;   

CALL novaReserva11('10009','Rafael Peixoto','8635','2023-04-03',7,60);