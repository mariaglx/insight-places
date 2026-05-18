CREATE TABLE resumo_reserva (
	reserva_id VARCHAR(255),
    cliente_id VARCHAR(255),
    valorTotal DECIMAL(10,2),
    descontoAplicado DECIMAL(10,2),
    valorFinal DECIMAL(10,2),
    PRIMARY KEY (reserva_id, cliente_id),
    FOREIGN KEY (reserva_id) REFERENCES reservas(reserva_id),
    FOREIGN KEY (cliente_id) REFERENCES clientes(cliente_id)
);


-- chama funções criadas no outro arquivo e insere os novos dados na nova tabela
DELIMITER $$ 
CREATE TRIGGER atualizarResumoReserva
AFTER INSERT ON reservas
FOR EACH ROW 
BEGIN 
	DECLARE desconto INT;
    DECLARE valorFinal DECIMAL(10,2);
	SET desconto = calcularDescontoPorDias(NEW.reserva_id);
    SET valorFinal = calcularValorFinalcomDesconto(NEW.reserva_id);
    INSERT INTO resumo_reserva(reserva_id, cliente_id, valorTotal, descontoAplicado, valorFinal)
	VALUES (NEW.reserva_id, NEW.cliente_id, NEW.preco_total, desconto, valorFinal);
END $$
DELIMITER ;


SELECT * FROM resumo_reserva;

INSERT INTO reservas (reserva_id, cliente_id, hospedagem_id, data_inicio, data_fim, preco_total)
VALUES ('10018', '47', '15', '2024-01-03','2024-01-13', 6500);