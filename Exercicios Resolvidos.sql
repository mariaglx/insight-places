-- 1 - Liste o nome e contato de todos os clientes cujo nome contenha a palavra "Silva".
SELECT nome, contato
FROM clientes
WHERE nome LIKE '%Silva%';

-- 2 - Mostre a quantidade de hospedagens por tipo, ordenando da maior quantidade para a menor.
SELECT tipo, COUNT(*) AS qnt_hospedagens 
FROM hospedagens
GROUP BY tipo ORDER BY qnt_hospedagens DESC; 

-- 3 - Liste os 5 clientes que mais gastaram em reservas (soma do preco_total), exibindo nome e valor total gasto.
SELECT c.nome, (SELECT SUM(preco_total) 
FROM reservas r
WHERE c.cliente_id = r.cliente_id) AS valor_total_gasto
FROM clientes c
ORDER BY valor_total_gasto DESC
LIMIT 5;

-- 4 - Liste todas as reservas exibindo: reserva_id, nome do cliente, tipo da hospedagem, data_inicio, data_fim e preco_total.
SELECT r.reserva_id, c.nome AS Nome, h.tipo AS tipo_Hospedagem, data_inicio, data_fim 
FROM reservas r
INNER JOIN clientes c ON r.cliente_id = c.cliente_id 
INNER JOIN hospedagens h ON r.hospedagem_id = h.hospedagem_id;

-- 5 - Liste todas as hospedagens e, quando houver, a média de notas das avaliações. Hospedagens sem avaliação devem aparecer com NULL.
SELECT h.hospedagem_id AS Hospedagem, AVG(a.nota) AS Nota_media
FROM hospedagens h
LEFT JOIN avaliacoes a ON a.hospedagem_id = h.hospedagem_id
GROUP BY h.hospedagem_id;

-- 6 - Liste todas as reservas cujo preco_total seja maior que a média geral de preços de todas as reservas.
SELECT * FROM reservas
WHERE preco_total > (SELECT AVG(preco_total) FROM reservas)
ORDER BY preco_total;

-- 7 - Liste o nome dos proprietários que possuem hospedagens localizadas no estado de "SP".
SELECT p.nome FROM proprietarios p
INNER JOIN hospedagens h ON h.proprietario_id = p.proprietario_id
INNER JOIN enderecos e ON e.endereco_id = h.endereco_id
WHERE e.estado = 'SP'
GROUP BY p.nome;

-- 8 - Para cada hospedagem, exiba o hospedagem_id, o tipo e a quantidade total de reservas associadas.
SELECT h.hospedagem_id, h.tipo, 
(SELECT COUNT(*) FROM reservas r WHERE r.hospedagem_id = h.hospedagem_id) AS total_reservas
FROM hospedagens h
ORDER BY total_reservas DESC;

-- 9 - Crie uma procedure chamada reservas_por_periodo que receba duas datas (pDataInicio e pDataFim) como parâmetro e retorne todas as reservas dentro desse período, incluindo nome do cliente, tipo da hospedagem, cidade e o valor total.
DROP PROCEDURE IF EXISTS reservas_por_periodo;
DELIMITER $$
CREATE PROCEDURE reservas_por_periodo(pDataInicio DATE, pDataFIm DATE)
    BEGIN
		SELECT r.reserva_id, c.nome AS nome_cliente, h.tipo AS tipo_hospedagem, e.cidade, 
			(SELECT AVG(nota) FROM avaliacoes a WHERE r.hospedagem_id = a.hospedagem_id) AS nota_media 
        FROM reservas r
        INNER JOIN clientes ON c.cliente_id = h.cliente_id
        INNER JOIN hospedagens h ON h.hospedagem_id = r.hospedagem_id
        INNER JOIN enderecos e ON e.endereco_id = h.endereco_id
        WHERE data_inicio BETWEEN pDataInicio AND pDataFim
		AND data_fim BETWEEN pDataInicio AND pDataFim;
    END $$
DELIMITER ;

call reservas_por_periodo('2024-01-01', '2024-12-31');

-- 10 - Crie uma view chamada view_resumo_hospedagens que exiba para cada hospedagem: o tipo, cidade, estado, nome do proprietário, total de reservas, receita total e média de avaliações.
DROP VIEW IF EXISTS view_resumo_hospedagens;
CREATE VIEW view_resumo_hospedagens	AS 
	SELECT h.hospedagem_id, h.tipo, e.cidade, e.estado, p.nome AS proprietario, 
		(SELECT COUNT(*) FROM reservas r WHERE h.hospedagem_id = r.hospedagem_id) AS total_reservas, 
		COALESCE((SELECT SUM(preco_total) FROM reservas r WHERE h.hospedagem_id = r.hospedagem_id), 'Sem receita') AS receita_total,
		COALESCE((SELECT AVG(nota) FROM avaliacoes a WHERE a.hospedagem_id = h.hospedagem_id), 'Sem nota') AS Nota_media
	FROM hospedagens h
	INNER JOIN proprietarios p ON p.proprietario_id = h.proprietario_id
	INNER JOIN enderecos e ON e.endereco_id = h.endereco_id
	GROUP BY hospedagem_id; 

SELECT * FROM view_resumo_hospedagens;