-- VALIDAÇÃO DE DADOS
    -- utilizando CASE CONDITIONAL
USE `insight_places`;
DROP procedure IF EXISTS `insight_places`.`novaReserva10`;
DELIMITER $$
USE `insight_places`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `novaReserva10`
(vReserva VARCHAR(10), vClienteNome VARCHAR(150),
vHospedagem VARCHAR(10),vDataInicio DATE, vDataFinal DATE,
 vPrecoUnitario DECIMAL (10,2))
BEGIN
	DECLARE vCliente VARCHAR(10);
	DECLARE vDias INT DEFAULT 0;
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
		SET vDias = (SELECT DATEDIFF (vDataFinal, vDataInicio));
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

CALL novaReserva10('10008','Maria Wirth','8635','2023-04-02',
'2023-04-03', 50); 
CALL novaReserva10('10008','Júlia Pires','8635','2023-04-02',
'2023-04-03', 50); 
CALL novaReserva10('10008','Luana Moura','8635','2023-04-02',
'2023-04-03', 50); 