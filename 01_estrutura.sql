

CREATE TABLE Produto
(
    Cod_produto INTEGER NOT NULL,
    Fornecedor VARCHAR(100) NOT NULL,
    Valor DECIMAL(10,2) NOT NULL,
    Disponibilidade_estoque BOOLEAN NOT NULL DEFAULT TRUE,
    Tamanho VARCHAR(10) NOT NULL,
    Nome VARCHAR(100) NOT NULL,
    fk_Funcionario_Id INTEGER NOT NULL,

    CONSTRAINT pk_produto
        PRIMARY KEY(Cod_produto),

    CONSTRAINT chk_produto_valor
        CHECK (Valor >= 0),

    CONSTRAINT fk_produto_funcionario
        FOREIGN KEY(fk_Funcionario_Id)
        REFERENCES Funcionario(Id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);




CREATE TABLE Cliente
(
    Cod_cliente INTEGER NOT NULL,
    Nome VARCHAR(100) NOT NULL,
    Telefone VARCHAR(20) NULL,
    Email VARCHAR(100) NULL,

    CONSTRAINT pk_cliente
        PRIMARY KEY(Cod_cliente)
);




CREATE TABLE pedidos
(
    Cod_pedido INTEGER NOT NULL,
    Valor_pedido DECIMAL(10,2) NOT NULL,
    Data DATE NOT NULL,
    fk_Funcionario_Id INTEGER NOT NULL,
    fk_Cliente_Cod_cliente INTEGER NOT NULL,

    CONSTRAINT pk_pedidos
        PRIMARY KEY(Cod_pedido),

    CONSTRAINT chk_pedidos_valor
        CHECK (Valor_pedido >= 0),

    CONSTRAINT fk_pedidos_funcionario
        FOREIGN KEY(fk_Funcionario_Id)
        REFERENCES Funcionario(Id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_pedidos_cliente
        FOREIGN KEY(fk_Cliente_Cod_cliente)
        REFERENCES Cliente(Cod_cliente)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);


CREATE TABLE Itens_pedido
(
    Quantidade INTEGER NOT NULL,
    Cod_pedido INTEGER NOT NULL,
    Cod_produto INTEGER NOT NULL,

    CONSTRAINT pk_itens_pedido
        PRIMARY KEY(Cod_pedido, Cod_produto),

    CONSTRAINT chk_itens_quantidade
        CHECK (Quantidade >= 1),

    CONSTRAINT fk_itens_pedido
        FOREIGN KEY(Cod_pedido)
        REFERENCES pedidos(Cod_pedido)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_itens_produto
        FOREIGN KEY(Cod_produto)
        REFERENCES Produto(Cod_produto)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);



CREATE TABLE Funcionario
(
    Id INTEGER NOT NULL,
    Nome VARCHAR(100) NOT NULL,
    Salario DECIMAL(10,2) NOT NULL,
    Sexo VARCHAR(20) NOT NULL,

    CONSTRAINT pk_funcionario
        PRIMARY KEY(Id),

    CONSTRAINT chk_funcionario_salario
        CHECK (Salario >= 0)
);



CREATE TABLE Camisa
(
    Cod_produto INTEGER NOT NULL,
    Tipo_gola VARCHAR(30) NULL,
    Tipo_manga VARCHAR(30) NULL,
    Tipo_abotoamento VARCHAR(30) NULL,
    Tipo_caimento VARCHAR(30) NOT NULL,

    CONSTRAINT pk_camisa
        PRIMARY KEY(Cod_produto),

    CONSTRAINT fk_camisa_produto
        FOREIGN KEY(Cod_produto)
        REFERENCES Produto(Cod_produto)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);




CREATE TABLE Calca
(
    Cod_produto INTEGER NOT NULL,
    Tipo_cintura VARCHAR(30) NOT NULL,
    Tipo_modelagem VARCHAR(30) NULL,
    Comprimento VARCHAR(30) NULL,
    Tipo_fechamento VARCHAR(30) NULL,

    CONSTRAINT pk_calca
        PRIMARY KEY(Cod_produto),

    CONSTRAINT fk_calca_produto
        FOREIGN KEY(Cod_produto)
        REFERENCES Produto(Cod_produto)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
