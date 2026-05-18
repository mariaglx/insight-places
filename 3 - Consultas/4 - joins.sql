SELECT * FROM reservas, hospedagens;

SELECT reserva_id, preco_total, cliente_id, tipo, ativo
FROM reservas r
LEFT JOIN hospedagens h 
ON r.hospedagem_id = h.hospedagem_id
WHERE ativo='0';

-- aqui deixa as hospedagens que ainda nao foram reservadas
SELECT * FROM reservas r
RIGHT JOIN hospedagens h 
ON r.hospedagem_id = h.hospedagem_id;

-- aqui tira fora as hospedagens que não tem reservas ainda 
SELECT * FROM reservas r
LEFT JOIN hospedagens h 
ON r.hospedagem_id = h.hospedagem_id
GROUP BY reserva_id
ORDER BY h.hospedagem_id asc;