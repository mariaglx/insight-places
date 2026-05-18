-- utiliza a estrutura de cursor para iterar sobre os registros da tabela temporária
USE `insight_places`;
DROP procedure IF EXISTS `insight_places`.`loopingCursor`;
DELIMITER $$
USE `insight_places`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `loopingCursor`()
BEGIN
	DECLARE fimCursor INT DEFAULT 0;
    DECLARE vNome VARCHAR(255);
    DECLARE vEmail VARCHAR(255);
    DECLARE cursor1 CURSOR FOR SELECT nome, email FROM temp_nomes;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET fimCursor = 1;
    OPEN cursor1;
    FETCH cursor1 INTO vNome, vEmail;
    WHILE fimCursor = 0 DO
        SELECT vNome vEmail;
        FETCH cursor1 INTO vNome, vEmail;
	END WHILE;
    CLOSE cursor1;
END$$
DELIMITER ;

DROP TEMPORARY TABLE IF EXISTS temp_nomes;
CREATE TEMPORARY TABLE temp_nomes (nome VARCHAR(255));
CALL incluiUsuariosLista('João,Pedro,Paulo,Maria,Lucia,Joana,Beatriz');
SELECT * FROM temp_nomes;

CALL loopingCursor();