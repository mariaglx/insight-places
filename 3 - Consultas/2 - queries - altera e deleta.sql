-- Alterando tabelas
ALTER TABLE proprietarios 
ADD COLUMN qtd_hospedagens INT;

ALTER TABLE alugueis RENAME TO reservas;

ALTER TABLE reservas RENAME COLUMN aluguel_id TO reserva_id;

-- Modificando dados do banco
UPDATE hospedagens
SET ativo=1
WHERE hospedagem_id IN ('1','10','100');

SELECT * FROM proprietarios;
UPDATE proprietarios 
SET contato = 'daniela_120@email.com'
WHERE proprietario_id = '1009';

-- Deletando tabelas e conflito de chave estrangeira
DELETE FROM avaliacoes
WHERE hospedagem_id IN ('10000', '1001');

DELETE FROM reservas
WHERE hospedagem_id IN ('10000', '1001');

DELETE FROM hospedagens
WHERE hospedagem_id IN ('10000', '1001');