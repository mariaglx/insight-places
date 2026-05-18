-- SELECT DAYOFWEEK(STR_TO_DATE('2023-01-01', '%Y-%m-%d')) AS dia_da_semana

USE `insight_places`;
DROP procedure IF EXISTS `insight_places`.`novaReserva12`;
DELIMITER $$
USE `insight_places`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `novaReserva12`
(vReserva VARCHAR(10), vClienteNome VARCHAR(150),
vHospedagem VARCHAR(10),vDataInicio DATE, vDias INT,
 vPrecoUnitario DECIMAL (10,2))
BEGIN
	DECLARE vCliente VARCHAR(10);
    DECLARE vContador INT;
    DECLARE vDiaSemana INT;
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
        SET vContador = 1;
        SET vDataFinal = vDataInicio;
        WHILE vContador < vDias
        DO
			SET vDiaSemana = (SELECT DAYOFWEEK(STR_TO_DATE(vDataFinal, '%Y-%m-%d')));
            IF (vDiaSemana <> 7 AND vDiaSemana <> 1) THEN -- sabado e domingo não conta diaria
				SET vContador = vContador + 1;
            END IF;
            SET vDataFInal = (SELECT vDataFinal + INTERVAL 1 DAY);
        END WHILE;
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

CALL novaReserva12('10010','Gabriela Pires','8635','2023-04-12',5,65);
SELECT * FROM reservas WHERE reserva_id = '10010';