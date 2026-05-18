DROP VIEW IF EXISTS view_metricas_proprietario;
CREATE VIEW view_metricas_proprietario AS
    SELECT
        p.nome AS Proprietario,
        COUNT(DISTINCT h.hospedagem_id) AS total_hospedagens,
        MIN(primeira_data) AS primeira_data,
        SUM(total_dias) AS total_dias,
        SUM(dias_ocupados) AS dias_ocupados,
        ROUND((SUM(dias_ocupados) / SUM(total_dias)) * 100) AS taxa_ocupacao
    FROM(
        SELECT 
            hospedagem_id,
            MIN(data_inicio) AS primeira_data,
            SUM(DATEDIFF(data_fim, data_inicio)) AS dias_ocupados,
            DATEDIFF(MAX(data_fim), MIN(data_inicio)) AS total_dias
        FROM 
            reservas
        GROUP BY 
            hospedagem_id
        ) tabela_taxa_ocupacao
    JOIN
        hospedagens h ON tabela_taxa_ocupacao.hospedagem_id = h.hospedagem_id
    JOIN
        proprietarios p ON h.proprietario_id = p.proprietario_id
    GROUP BY
        p.proprietario_id
    ORDER BY
        total_dias DESC;
        
SELECT * FROM view_metricas_proprietario;


CREATE VIEW view_dados_regiao AS
SELECT
    rg.regiao,
    AVG(r.preco_total / DATEDIFF(r.data_fim, r.data_inicio)) AS media_preco_reserva,
    MAX(r.preco_total / DATEDIFF(r.data_fim, r.data_inicio)) AS max_preco_dia,
    MIN(r.preco_total / DATEDIFF(r.data_fim, r.data_inicio)) AS min_preco_dia,
    AVG(DATEDIFF(r.data_fim, r.data_inicio)) AS media_dias_reserva
FROM
    reservas r
JOIN
    hospedagens h ON r.hospedagem_id = h.hospedagem_id
JOIN
    enderecos e ON h.endereco_id = e.endereco_id
JOIN 
    regioes_geograficas rg ON rg.estado = e.estado
GROUP BY
    rg.regiao;
    
SELECT * FROM view_dados_regiao;


CREATE VIEW ocupacao_por_regiao_tempo AS
SELECT
    rg.regiao,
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
    regioes_geograficas rg ON rg.estado = e.estado
GROUP BY
    rg.regiao, YEAR(data_inicio), MONTH(data_inicio)
ORDER BY
    rg.regiao, ano, mes;
    
SELECT * from ocupacao_por_regiao_tempo;

SELECT * from ocupacao_por_regiao_tempo
WHERE regiao='Sudeste' AND ano = 2023;