-- seleciona a quantidade de registros de cada tabela
SELECT 
	(SELECT COUNT(*) FROM reservas) as reservas,
	(SELECT COUNT(*) FROM avaliacoes) as avaliacoes,
    (SELECT COUNT(*) FROM clientes) as clientes,
    (SELECT COUNT(*) FROM enderecos) as enderecos,
    (SELECT COUNT(*) FROM hospedagens) as hospedagens,
    (SELECT COUNT(*) FROM proprietarios) as proprietarios;
  
-- seleciona a media de notas das hospedagens por tipo 
SELECT AVG(nota) media, tipo 
FROM avaliacoes a
JOIN hospedagens h
ON h.hospedagem_id = a.hospedagem_id
GROUP BY tipo;

-- usando função númerica
SELECT TRUNCATE(AVG(nota), 2) media, tipo 
FROM avaliacoes a
JOIN hospedagens h
ON h.hospedagem_id = a.hospedagem_id
GROUP BY tipo;

-- usando outra função númerica
SELECT ROUND(AVG(nota), 2) media, tipo 
FROM avaliacoes a
JOIN hospedagens h
ON h.hospedagem_id = a.hospedagem_id
GROUP BY tipo;

-- seleciona status da nota conforme o caso e a quantidade
SELECT
	CASE nota
		WHEN 5 THEN 'Excelente'
		WHEN 4 THEN 'Ótimo'
		WHEN 3 THEN 'Muito bom'
		WHEN 2 THEN 'Bom'
		ELSE 'Ruim'
	END AS StatusNota,
    COUNT(*) AS Quantidade
FROM avaliacoes
GROUP BY StatusNota
ORDER BY Quantidade DESC;

-- apresenta valores de reservas 
SELECT tipo, SUM(preco_total) valorTotal , MAX(preco_total) maiorValor, MIN(preco_total) menorValor
FROM reservas r
JOIN hospedagens h
ON h.hospedagem_id = r.hospedagem_id
GROUP BY tipo;

-- utilizando função de strings para limpar espaços e juntar com outro registro
SELECT CONCAT(TRIM(nome), ', O email é: ' ,contato) nomeContato FROM clientes;

SELECT CONCAT(nome, ', O email é: ' ,contato) FROM clientes;

-- formata cpf
SELECT TRIM(nome) Nome, 
    CONCAT(SUBSTRING(cpf, 1, 3), '.',SUBSTRING(cpf,5,3), '.',SUBSTRING(cpf,9,3), '-',SUBSTRING(cpf, 10, 2)) AS CPF_Formatado
FROM clientes;

-- seleciona a nota media e o total de avaliações de hospedagens por tipo
SELECT AVG(nota) mediaNotas, UPPER(cidade) Cidade, COUNT(avaliacao_id) as total_avaliacoes
FROM hospedagens h
JOIN enderecos e ON e.endereco_id = h.endereco_id 
JOIN avaliacoes a ON a.hospedagem_id = h.hospedagem_id
GROUP BY cidade
ORDER BY mediaNotas desc, total_avaliacoes DESC;

-- seleciona quantidade de diarias por cliente
SELECT TRIM(nome) AS Nome, DATEDIFF(data_fim, data_inicio) AS TotalDias 
FROM reservas r
JOIN clientes c ON r.cliente_id = c.cliente_id;

-- seleciona a quantidade total de diarias de cada tipo de hospedagem
SELECT tipo, SUM(DATEDIFF(data_fim, data_inicio)) AS TotalDias 
FROM reservas r
JOIN hospedagens h ON r.hospedagem_id = h.hospedagem_id
GROUP BY tipo; 