-- gerencia a inclusão de múltiplos clientes em uma hospedagem usando uma tabela temporária, devido à limitação estrutural da base de dados
USE `insight_places`;
DROP procedure IF EXISTS `insight_places`.`novasReservasFinal`;
DELIMITER $$
USE `insight_places`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `novasReservasFinal`(lista VARCHAR(255), 
vHospedagem VARCHAR(10),vDataInicio DATE, vDias INT, vPrecoUnitario DECIMAL (10,2))
BEGIN
	DECLARE vClienteNome VARCHAR(150);
	DECLARE fimCursor INT DEFAULT 0;
    DECLARE vNome VARCHAR(255);
    DECLARE cursor1 CURSOR FOR SELECT nome FROM temp_nomes;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET fimCursor = 1;
    DROP TEMPORARY TABLE IF EXISTS temp_nomes;
	CREATE TEMPORARY TABLE temp_nomes (nome VARCHAR(255));
    CALL incluiUsuariosLista(lista);
    OPEN cursor1;
    FETCH cursor1 INTO vNome;
    WHILE fimCursor = 0 DO
        SET vClienteNome = vNome;
        CALL novaReserva14 (vClienteNome, vHospedagem, vDataInicio, vDias, vPrecoUnitario);
        FETCH cursor1 INTO vNome;
	END WHILE;
    CLOSE cursor1;
END$$
DELIMITER ;


CALL novasReservasFinal('Gabriel Carvalho,Erick Oliveira,Catarina Correia,Lorena Jesus',
'8635','2023-06-03',5,80);

SELECT * FROM reservas WHERE reserva_id IN ('10013','10014','10015','10016');