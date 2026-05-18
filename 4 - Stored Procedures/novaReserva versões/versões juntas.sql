-- procedure inicial, declarando variáveis
USE `insight_places`;
DROP procedure IF EXISTS `insight_places`.`novaReserva`;
DELIMITER $$
USE `insight_places`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `novaReserva`()
BEGIN
	DECLARE vReserva VARCHAR(10) DEFAULT 10001;
    DECLARE vCliente VARCHAR(10) DEFAULT 1002;
    DECLARE vHospedagem VARCHAR(10) DEFAULT 8635;
    DECLARE vDataInicio DATE DEFAULT '2023-03-01';
	DECLARE vDataFinal DATE DEFAULT '2023-03-05';
    DECLARE VPrecoTotal DECIMAL (10,2) DEFAULT 550.23;
    SELECT vReserva, vCliente, vHospedagem, vDataInicio, 
    vDataFinal, vPrecoTotal;
END$$
DELIMITER ;

CALL novaReserva;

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
CALL novareserva2;


-- declarando as variáveis dentro dos parâmetros
USE `insight_places`;
DROP procedure IF EXISTS `insight_places`.`novaReserva3`;
DELIMITER $$
USE `insight_places`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `novaReserva3`
(vReserva VARCHAR(10),vCliente VARCHAR(10),
vHospedagem VARCHAR(10),vDataInicio DATE, vDataFinal DATE,
 vPrecoTotal DECIMAL (10,2))
BEGIN
    INSERT INTO reservas VALUES 
    (vReserva, vCliente, vHospedagem, vDataInicio,
    vDataFinal, vPrecoTotal);
END$$
DELIMITER ;

CALL novaReserva3('10002','1003','8635','2023-03-06',
'2023-03-10',600);
SELECT * FROM reservas WHERE reserva_id = '10002';

CALL novaReserva3('10003','1004','8635', '2023-03-11', '2023-03-14',435);
SELECT * FROM reservas WHERE reserva_id IN ('10002','10003');


-- calculos de diferença e valor total, atribuindo a novas variáveis
USE `insight_places`;
DROP procedure IF EXISTS `insight_places`.`novaReserva4`;
DELIMITER $$
USE `insight_places`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `novaReserva4`
(vReserva VARCHAR(10),vCliente VARCHAR(10),
vHospedagem VARCHAR(10),vDataInicio DATE, vDataFinal DATE,
 vPrecoUnitario DECIMAL (10,2))
BEGIN
	DECLARE vDias INT DEFAULT 0;
    DECLARE vPrecoTotal DECIMAL(10,2);
    SET vDias = (SELECT DATEDIFF (vDataFinal, vDataInicio));
	SET vPrecoTotal = vDias * vPrecoUnitario;
    INSERT INTO reservas VALUES 
    (vReserva, vCliente, vHospedagem, vDataInicio,
    vDataFinal, vPrecoTotal);
END$$
DELIMITER ;

CALL novaReserva4('10004','1005','8635','2023-03-13',
'2023-03-16',50);

SELECT * FROM reservas WHERE reserva_id = '10004';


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
SELECT * FROM reservas WHERE reserva_id = '10008';

-- VALIDAÇÃO DE DADOS
	-- estrutura if then else
	-- identificando erro de clientes com o mesmo nome
USE `insight_places`;
DROP procedure IF EXISTS `insight_places`.`novaReserva7`;
DELIMITER $$
USE `insight_places`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `novaReserva7`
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
    IF vNumCliente > 1 THEN
		SET vMensagem = 'Este cliente não pode ser usado para incluir a reserva pelo nome';
		SELECT vMensagem;
	ELSE
		SET vDias = (SELECT DATEDIFF (vDataFinal, vDataInicio));
		SET vPrecoTotal = vDias * vPrecoUnitario;
		SELECT cliente_id INTO vCliente FROM clientes WHERE nome = vClienteNome;
		INSERT INTO reservas VALUES (vReserva, vCliente, vHospedagem, vDataInicio,
		vDataFinal, vPrecoTotal);
		SET vMensagem = 'Reserva incluida na base de dados com sucesso.';
		SELECT vMensagem;
    END IF;
END$$
DELIMITER ;    

SELECT * FROM clientes WHERE nome = 'Júlia Pires';

CALL novaReserva7('10007','Júlia Pires','8635','2023-03-17',
'2023-03-26',50);   


-- VALIDAÇÃO DE DADOS
	-- if then elseif 
	-- cliente não existe na tabela 
CALL novaReserva7('10007','Maria Wirth','8635','2023-03-30',
'2023-04-02', 50);   
SELECT * FROM clientes WHERE nome = 'Maria Wirth'; -- retorna nulo
SELECT * FROM reservas WHERE reserva_id = '10009'; -- não puxa o cliente
DELETE FROM reservas WHERE reserva_id = '10009';

USE `insight_places`;
DROP procedure IF EXISTS `insight_places`.`novaReserva8`;
DELIMITER $$
USE `insight_places`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `novaReserva8`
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
    IF vNumCliente > 1 THEN
		SET vMensagem = 'Este cliente não pode ser usado para incluir a reserva pelo nome';
		SELECT vMensagem;
	ELSEIF vNumCliente = 0 THEN 
		SET vMensagem = 'Este cliente não pode ser usado para incluir a reserva porque não existe.';
		SELECT vMensagem; 
    ELSE
		SET vDias = (SELECT DATEDIFF (vDataFinal, vDataInicio));
		SET vPrecoTotal = vDias * vPrecoUnitario;
		SELECT cliente_id INTO vCliente FROM clientes WHERE nome = vClienteNome;
		INSERT INTO reservas VALUES (vReserva, vCliente, vHospedagem, vDataInicio,
		vDataFinal, vPrecoTotal);
		SET vMensagem = 'Reserva incluido na base de dados com sucesso.';
		SELECT vMensagem;
    END IF;
END$$
DELIMITER ;   

CALL novaReserva8('10007','Maria Wirth','8635','2023-03-30',
'2023-04-02', 50); 


-- utilizando CASE-END CASE
USE `insight_places`;
DROP procedure IF EXISTS `insight_places`.`novaReserva9`;
DELIMITER $$
USE `insight_places`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `novaReserva9`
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
    CASE vNumCliente
    WHEN 0 THEN 
		SET vMensagem = 'Este cliente não pode ser usado para incluir a reserva porque não existe.';
		SELECT vMensagem;
	WHEN 1 THEN 
		SET vDias = (SELECT DATEDIFF (vDataFinal, vDataInicio));
		SET vPrecoTotal = vDias * vPrecoUnitario;
		SELECT cliente_id INTO vCliente FROM clientes WHERE nome = vClienteNome;
		INSERT INTO reservas VALUES (vReserva, vCliente, vHospedagem, vDataInicio,
		vDataFinal, vPrecoTotal);
		SET vMensagem = 'Reserva incluida na base de dados com sucesso.';
		SELECT vMensagem;
    ELSE 
		SET vMensagem = 'Este cliente não pode ser usado para incluir a reserva pelo nome';
		SELECT vMensagem;
    END CASE;
END$$
DELIMITER ;   

CALL novaReserva9('10007','Maria Wirth','8635','2023-03-30',
'2023-04-02', 50); 
CALL novaReserva9('10007','Júlia Pires','8635','2023-03-30',
'2023-04-02', 50); 
CALL novaReserva9('10007','Luana Moura','8635','2023-03-30',
'2023-04-02', 50); 


-- utilizando CASE CONDICIONAL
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

DELETE FROM reservas WHERE reserva_id = '10009';
CALL novaReserva10('10008','Maria Wirth','8635','2023-03-30',
'2023-04-02', 50); 
CALL novaReserva10('10008','Júlia Pires','8635','2023-03-30',
'2023-04-02', 50); 
CALL novaReserva10('10008','Luana Moura','8635','2023-04-02',
'2023-04-03', 50); 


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



USE `insight_places`;
DROP procedure IF EXISTS `insight_places`.`novaReserva13`;
DELIMITER $$
USE `insight_places`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `novaReserva13`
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
		CALL calculaDataFinal(vDataInicio, vDataFinal, vDias);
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

CALL novaReserva13('10011','Lívia Fogaça','8635','2023-04-20',10,65);

SELECT * FROM reservas WHERE reserva_id = '10011';




SELECT reserva_id, CAST(reserva_id AS UNSIGNED) FROM reservas;
SELECT MAX(reserva_id), MAX(CAST(reserva_id AS UNSIGNED)) FROM reservas;

SELECT MAX(CAST(reserva_id AS UNSIGNED)) + 1 FROM reservas;
SELECT CAST(MAX(CAST(reserva_id AS UNSIGNED)) + 1 AS CHAR)FROM reservas;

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
    SET vNumCliente = (SELECT COUNT(*) FROM clientes WHERE nome = vClienteNome);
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