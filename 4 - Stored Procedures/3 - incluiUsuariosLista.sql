-- adiciona nomes de uma lista em uma tabela temporária 
USE `insight_places`;
DROP procedure IF EXISTS `insight_places`.`incluiUsuariosLista`;
DELIMITER $$
USE `insight_places`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `incluiUsuariosLista`(lista VARCHAR (255))
BEGIN
    DECLARE nome VARCHAR(255);
    DECLARE restante VARCHAR(255);
    DECLARE pos INT;
    SET restante = lista;
    WHILE INSTR(restante,',') > 0 DO
        SET pos = INSTR(restante,',');
        SET nome = LEFT(restante, pos - 1);
        INSERT INTO temp_nomes VALUES (nome);
        SET restante = SUSBTRING(restante, pos + 1);
    END WHILE;
    IF TRIM(restante) <> '' THEN
        INSERT INTO temp_nomes VALUES (TRIM(restante));
    END IF;
END$$
DELIMITER ; 

DROP TEMPORARY TABLE IF EXISTS temp_nomes;
CREATE TEMPORARY TABLE temp_nomes (nome VARCHAR(255));
CALL incluiUsuariosLista('Luana Moura,Enrico Correia,Paulo Vieira,Marina Nunes');
SELECT * FROM temp_nomes;