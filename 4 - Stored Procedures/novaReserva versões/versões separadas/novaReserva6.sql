-- atribuindo valores select into 
USE `insight_places`;
DROP procedure IF EXISTS `insight_places`.`novaReserva6`;
DELIMITER $$
USE `insight_places`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `novaReserva6`
(vReserva VARCHAR(10), vClienteNome VARCHAR(150),
vHospedagem VARCHAR(10),vDataInicio DATE, vDataFinal DATE,
 vPrecoUnitario DECIMAL (10,2))
BEGIN
	DECLARE vCliente VARCHAR(10);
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
    SELECT cliente_id INTO vCliente FROM clientes WHERE nome = vClienteNome;
    INSERT INTO reservas VALUES (vReserva, vCliente, vHospedagem, vDataInicio,
    vDataFinal, vPrecoTotal);
    SET vMensagem = 'Reserva incluida na base de dados com sucesso.';
	SELECT vMensagem;
END$$
DELIMITER ;

SELECT * FROM clientes WHERE nome = 'Luana Moura'; -- conferir id 

CALL novaReserva6('10006','Luana Moura','8635','2023-03-27',
'2023-03-30',50);
SELECT * FROM reservas WHERE reserva_id = '10006';