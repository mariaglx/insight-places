-- tratamento de erros e exibição de mensagens
USE `insight_places`;
DROP procedure IF EXISTS `insight_places`.`novaReserva5`;
DELIMITER $$
USE `insight_places`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `novaReserva5`
(vReserva VARCHAR(10),vCliente VARCHAR(10),
vHospedagem VARCHAR(10),vDataInicio DATE, vDataFinal DATE,
 vPrecoUnitario DECIMAL (10,2))
BEGIN
	DECLARE vDias INT DEFAULT 0;
    DECLARE vPrecoTotal DECIMAL(10,2);
    DECLARE vMensagem VARCHAR(100);
    DECLARE EXIT HANDLER FOR 1452
    BEGIN
		SET vMensagem = 'Problema de chave estrangeira associado a alguma entidade da base.';
		SELECT vMensagem;
	END;
    SET vDias = (SELECT DATEDIFF (vDataFinal, vDataInicio));
	SET vPrecoTotal = vDias * vPrecoUnitario;
    INSERT INTO reservas VALUES 
    (vReserva, vCliente, vHospedagem, vDataInicio,
    vDataFinal, vPrecoTotal);
    SET vMensagem = 'Reserva incluida na base de dados com sucesso.';
	SELECT vMensagem;
END$$
DELIMITER ;

SELECT * FROM clientes WHERE cliente_id= '10001'; -- cliente não existe
CALL novaReserva5('10005','10001','8635','2023-03-13',
'2023-03-16',50); -- apresenta o erro

CALL novaReserva5('10005','1004','8635','2023-03-13',
'2023-03-16',50);