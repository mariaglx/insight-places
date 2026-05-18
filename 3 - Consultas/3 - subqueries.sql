SELECT preco_total FROM reservas
WHERE preco_total > 
(SELECT AVG(preco_total) FROM reservas)
ORDER BY preco_total ASC;

SELECT * FROM avaliacoes 
WHERE nota > (SELECT AVG(nota) FROM avaliacoes)
ORDER BY nota desc;

SELECT hospedagem_id, preco_total,
(SELECT AVG(preco_total) FROM reservas) AS mediaPreco FROM reservas;

select avg(preco_total) as mediapreco from reservas;

select * from hospedagens 
where endereco_id in (select endereco_id from enderecos where estado = 'SC');


select cidade, estado, (select count(*) from hospedagens h 
where e.endereco_id = h.endereco_id) total_hospedagens
from enderecos e;

SELECT e.cidade, e.estado, count(h.hospedagem_id) AS total_hospedagem
FROM enderecos e
JOIN hospedagens h
ON e.endereco_id = h.endereco_id
GROUP BY e.cidade, e.estado; 

select * from hospedagens
where ativo = 1;

SELECT AVG(preco_total) as preco_medio, SUM(preco_total) as valor_total, COUNT(reserva_id) as total_reservas
FROM (SELECT 
	r.reserva_id,
    r.preco_total, 
	r.data_inicio, 
    h.hospedagem_id,
    h.ativo 
FROM reservas as r
INNER JOIN hospedagens h
ON r.hospedagem_id = h.hospedagem_id
WHERE h.ativo = 1
AND r.data_inicio BETWEEN '2022-01-01' AND '2022-12-31'
) as relatorio_hospedagens;