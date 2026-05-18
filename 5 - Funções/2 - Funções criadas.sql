-- teste
DELIMITER $$
CREATE FUNCTION retornoConstante()
RETURNS VARCHAR(50) DETERMINISTIC
	BEGIN
		RETURN 'Seja bem-vindo(a)!';
	END$$
DELIMITER ;

SELECT retornoConstante();


-- função que calcula e arredonda media das notas de avaliações
DELIMITER $$
CREATE FUNCTION MediaAvaliacoes()
RETURNS FLOAT DETERMINISTIC 
	BEGIN 
		DECLARE media FLOAT;
		SELECT ROUND(AVG(nota), 2) MediaNotas INTO media FROM avaliacoes;
        RETURN media;
	END$$
DELIMITER ;

SELECT MediaAvaliacoes();


-- função que calcula a quantidade de hospedagens que ja foram ocupadas
USE `insight_places`;
DROP FUNCTION IF EXISTS `CalculaOcupacaoMedia`;
DELIMITER $$
CREATE FUNCTION CalculaOcupacaoMedia()
RETURNS DECIMAL(5,2) DETERMINISTIC
	BEGIN 
		DECLARE ocupacaoMedia DECIMAL(5,2);
        DECLARE totalHospedagens INT;
        DECLARE totalOcupadas INT;
        
        SELECT COUNT(*) INTO totalHospedagens FROM hospedagens;
        SELECT COUNT(*) INTO totalOcupadas FROM reservas;
        SET ocupacaoMedia = (totalOcupadas/totalHospedagens)*100;
        
        RETURN ocupacaoMedia;
	END$$
DELIMITER ;

SELECT CalculaOcupacaoMedia();


-- função que separa os números para formato cpf
USE `insight_places`;
DROP FUNCTION IF EXISTS `FormatandoCPF`;
DELIMITER $$
CREATE FUNCTION FormatandoCPF(clienteID INT)
	RETURNS VARCHAR (50) DETERMINISTIC
    BEGIN
		DECLARE novoCPF VARCHAR(50);
        SET novoCPF = (SELECT CONCAT(SUBSTRING(cpf, 1, 3), '.',SUBSTRING(cpf,5,3), '.',SUBSTRING(cpf,9,3), '-',SUBSTRING(cpf, 10, 2)) AS CPF_Formatado
		FROM clientes WHERE cliente_id = clienteID);
        RETURN novoCPF;
    END$$
DELIMITER ;

SELECT FormatandoCPF(1) AS CPF;


-- tira espaços do nome 
SELECT TRIM(nome) Nome, FormatandoCPF(1) AS CPF FROM clientes WHERE cliente_id = 1;


SELECT * FROM reservas;
SELECT preco_total into precoTotal from reservas;
SELECT DATEDIFF(data_fim, data_inicio)  from reservas;


-- funcao que retorna o nome e o valor de diária paga para cada hóspede
USE `insight_places`;
DROP FUNCTION IF EXISTS `infoReserva`;
DELIMITER $$
CREATE FUNCTION infoReserva(reservaID INT)
	RETURNS	VARCHAR (255) DETERMINISTIC
    BEGIN
        DECLARE nomeCliente VARCHAR(100);
        DECLARE precoTotal DECIMAL (10,2);
        DECLARE dias INT;
        DECLARE valorDiaria DECIMAL(10,2);
        DECLARE resultado VARCHAR(255);
        SELECT c.nome, r.preco_total, DATEDIFF(data_fim, data_inicio)
        INTO nomeCliente, precoTotal, dias
        FROM reservas r
        JOIN clientes c ON r.cliente_id = c.cliente_id
        WHERE r.reserva_id = reservaID;
        SET valorDiaria = precoTotal / dias;     
        SET resultado = CONCAT('Nome: ', nomeCliente, ', Valor Diário: R$', FORMAT(valorDiaria,2));
        RETURN resultado;
    END$$
DELIMITER ;

SELECT infoReserva(1);


-- função que lista hospedagens disponíveis 
USE `insight_places`;
DROP FUNCTION IF EXISTS `HospedagensDisponiveis`;
DELIMITER $$
CREATE FUNCTION HospedagensDisponiveis(tipoHospedagem VARCHAR(50))
	RETURNs VARCHAR(255) DETERMINISTIC
    BEGIN
        declare disponiveis INT;
        SELECT count(*)INTO disponiveis from hospedagens where tipo = tipoHospedagem;
        RETURN disponiveis;
    END$$
DELIMITER ;

select HospedagensDisponiveis('hotel');



-- teste de lógica
SELECT cliente_id, data_inicio, data_fim, DATEDIFF(data_fim, data_inicio)
AS totalDias,
CASE 
	WHEN DATEDIFF(data_fim, data_inicio) BETWEEN 4 AND 6 THEN 5 
    WHEN DATEDIFF(data_fim, data_inicio) BETWEEN 7 AND 9 THEN 10
    WHEN DATEDIFF(data_fim, data_inicio) >= 10 THEN 15
    ELSE 0
    END AS descontoPercentual
FROM reservas
WHERE reserva_id = reservaID; 


-- desconto nas diarias a partir de 4 dias 
DELIMITER $$
CREATE FUNCTION calcularDescontoPorDias(reservaID INT)
RETURNS INT DETERMINISTIC
BEGIN
    DECLARE desconto INT;
    SELECT
    CASE 
        WHEN DATEDIFF(data_fim, data_inicio) BETWEEN 4 AND 6 THEN 5 
        WHEN DATEDIFF(data_fim, data_inicio) BETWEEN 7 AND 9 THEN 10
        WHEN DATEDIFF(data_fim, data_inicio) >= 10 THEN 15
        ELSE 0
        END INTO desconto
    FROM reservas
    WHERE reserva_id = reservaID; 
    RETURN desconto;
END$$
DELIMITER ; 

SELECT calcularDescontoPorDias (1001);


-- calcula desconto conforme valor chamando na função acima 
DELIMITER $$
CREATE FUNCTION calcularValorFinalcomDesconto(reservaID INT)
    RETURNS DECIMAL (10,2) DETERMINISTIC 
    BEGIN
        DECLARE valorTotal DECIMAL (10,2);
        DECLARE desconto INT;
        DECLARE valorFinal DECIMAL(10,2);

        SELECT preco_total INTO valorTotal FROM reservas WHERE reserva_id = reservaID;
        SET desconto = calcularDescontoPorDias(reservaID);
        SET valorFinal = valorTotal - (valorTotal * desconto / 100);
        RETURN valorFinal;
    END$$
DELIMITER ;

SELECT calcularValorFinalcomDesconto(1);