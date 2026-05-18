DELIMITER $$
DROP PROCEDURE IF EXISTS get_dados_por_regiao;
CREATE PROCEDURE get_dados_por_regiao(regiao_nome VARCHAR(255))
BEGIN
	SELECT
		YEAR(data_inicio) AS ano,
		MONTH(data_inicio) AS mes,
		COUNT(*) AS total_reservas
	FROM
		reservas r
	JOIN
		hospedagens h ON r.hospedagem_id = h.hospedagem_id
	JOIN
		enderecos e ON h.endereco_id = e.endereco_id
	JOIN
		regioes_geograficas rg ON e.estado = rg.estado
	WHERE 
		rg.regiao = regiao_nome
	GROUP BY
		ano, mes
	ORDER BY
		ano, mes;
END$$
DELIMITER ;  

CALL get_dados_por_regiao('Sul');