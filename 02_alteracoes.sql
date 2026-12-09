ALTER TABLE Calca
	 ALTER COLUMN Tipo_modelagem TYPE VARCHAR(20);


ALTER TABLE pedidos
    ADD COLUMN observacao VARCHAR(200) NULL;


ALTER TABLE Itens_pedido
    ADD CONSTRAINT ck_itens_quantidade
    CHECK (Quantidade > 0);
