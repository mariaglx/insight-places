-- Selecionando dados
SELECT * FROM enderecos;
SELECT * FROM clientes;
SELECT * FROM proprietarios;
SELECT * FROM hospedagens;
SELECT * FROM alugueis;
SELECT * FROM avaliacoes;

-- Filtrando hospedagens 
SELECT * FROM avaliacoes
WHERE nota >= 4;

SELECT * FROM hospedagens 
WHERE tipo = 'hotel' AND ativo = 1;

-- Filtrando perfil dos clientes
SELECT cliente_id, AVG(preco_total) AS ticket_medio
FROM alugueis
GROUP BY cliente_id;

SELECT cliente_id, AVG (DATEDIFF(data_fim,data_inicio)) AS media_dias_estadia
FROM alugueis
GROUP BY cliente_id
ORDER BY media_dias_estadia DESC;

-- Filtrando Top 10 proprietários 
SELECT p.nome AS nome_proprietario, COUNT(h.hospedagem_id)
AS total_hospedagens_ativas 
FROM proprietarios p 
JOIN hospedagens h ON p.proprietario_id = h.proprietario_id 
WHERE h.ativo = 1 
GROUP BY p.nome
ORDER BY total_hospedagens_ativas DESC
LIMIT 10;

-- Filtrando proprietários com hospedagens inativas
SELECT p.nome AS nome_proprietario, COUNT(*) AS total_hospedagens_inativas
FROM proprietarios p 
JOIN hospedagens h ON p.proprietario_id = h.proprietario_id
WHERE h.ativo = 0
GROUP BY p.nome
ORDER BY total_hospedagens_inativas DESC

-- Filtrando meses e anos por quantidade de alugueis
SELECT YEAR(data_inicio) AS ano, 
MONTH(data_inicio) AS mes,
COUNT(*) AS total_alugueis
FROM alugueis 
GROUP BY ano, mes
ORDER BY total_alugueis DESC;