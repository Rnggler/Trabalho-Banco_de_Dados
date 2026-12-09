INSERT INTO Funcionario (Id, Nome, Salario, Sexo) VALUES
(1, 'Carlos Henrique', 3500.00, 'Masculino'),
(2, 'Mariana Oliveira', 4200.00, 'Feminino'),
(3, 'Pedro Augusto', 2800.00, 'Masculino'),
(4, 'Juliana Martins', 3900.00, 'Feminino'),
(5, 'Lucas Ferreira', 3100.00, 'Masculino'),
(6, 'Beatriz Santos', 4500.00, 'Feminino'),
(7, 'Rafael Costa', 3300.00, 'Masculino'),
(8, 'Camila Rodrigues', 3700.00, 'Feminino'),
(9, 'Gabriel Almeida', 2900.00, 'Masculino'),
(10, 'Fernanda Lima', 4100.00, 'Feminino');


INSERT INTO Cliente (Cod_cliente, Nome, Telefone, Email) VALUES
(1, 'Ana Carolina Souza', '(18) 99123-4567', 'ana.souza@email.com'),
(2, 'Bruno Mendes', '(18) 99234-5678', 'bruno.mendes@email.com'),
(3, 'Leticia Ferreira', '(18) 99345-6789', 'leticia.ferreira@email.com'),
(4, 'Marcos Vinicius', '(18) 99456-7890', 'marcos.v@email.com'),
(5, 'Isabela Rodrigues', '(18) 99567-8901', 'isabela.r@email.com'),
(6, 'Thiago Oliveira', '(18) 99678-9012', 'thiago.o@email.com'),
(7, 'Larissa Costa', '(18) 99789-0123', 'larissa.c@email.com'),
(8, 'Felipe Santos', '(18) 99890-1234', 'felipe.s@email.com'),
(9, 'Amanda Martins', '(18) 99901-2345', 'amanda.m@email.com'),
(10, 'Diego Almeida', '(18) 99111-2233', 'diego.a@email.com'),
(11, 'Isadora Lima', '(18) 99222-3344', 'isadora.l@email.com'),
(12, 'Matheus Ribeiro', '(18) 99333-4455', 'matheus.r@email.com'),
(13, 'Gabriela Nunes', '(18) 99444-5566', 'gabriela.n@email.com'),
(14, 'Vinicius Barbosa', NULL, 'vinicius.b@email.com'),
(15, 'Sofia Carvalho', NULL, NULL);


INSERT INTO Produto
(Cod_produto, Fornecedor, Valor, Disponibilidade_estoque, Tamanho, Nome, fk_Funcionario_Id)
VALUES
(1, 'ModaSul', 89.90, TRUE, 'M', 'Calca Jeans Skinny', 1),
(2, 'Jeans Premium', 119.90, TRUE, 'G', 'Calca Jeans Reta', 2),
(3, 'Fashion Brasil', 99.90, TRUE, 'P', 'Calca Jogger', 3),
(4, 'Denim House', 149.90, TRUE, 'GG', 'Calca Wide Leg', 4),
(5, 'ModaSul', 79.90, TRUE, 'M', 'Calca Moletom', 5),
(6, 'Jeans Premium', 129.90, TRUE, 'G', 'Calca Cargo', 6),
(7, 'Fashion Brasil', 159.90, TRUE, 'M', 'Calca Alfaiataria', 7),
(8, 'Denim House', 109.90, TRUE, 'P', 'Calca Flare', 8),
(9, 'ModaSul', 139.90, TRUE, 'GG', 'Calca Pantalona', 9),
(10, 'Jeans Premium', 99.90, TRUE, 'M', 'Calca Slim', 10),

(11, 'Fashion Brasil', 69.90, TRUE, 'M', 'Camisa Basica', 1),
(12, 'ModaSul', 89.90, TRUE, 'G', 'Camisa Polo', 2),
(13, 'Denim House', 129.90, TRUE, 'M', 'Camisa Social', 3),
(14, 'Jeans Premium', 149.90, TRUE, 'GG', 'Camisa Linho', 4),
(15, 'Fashion Brasil', 79.90, TRUE, 'P', 'Camisa Oversized', 5),
(16, 'ModaSul', 119.90, TRUE, 'G', 'Camisa Xadrez', 6),
(17, 'Denim House', 99.90, TRUE, 'M', 'Camisa Estampada', 7),
(18, 'Jeans Premium', 169.90, TRUE, 'GG', 'Camisa Social Premium', 8),
(19, 'Fashion Brasil', 139.90, TRUE, 'G', 'Camisa Manga Bufante', 9),
(20, 'ModaSul', 89.90, FALSE, 'P', 'Camisa Colecao Especial', 10);


INSERT INTO Calca
(Cod_produto, Tipo_cintura, Tipo_modelagem, Comprimento, Tipo_fechamento)
VALUES
(1, 'Media', 'Skinny', 'Longo', 'Ziper'),
(2, 'Alta', 'Reta', 'Longo', 'Botao'),
(3, 'Media', 'Jogger', 'Longo', 'Elastico'),
(4, 'Alta', 'Wide Leg', 'Longo', 'Ziper'),
(5, 'Media', 'Moletom', 'Longo', 'Elastico'),
(6, 'Alta', 'Cargo', 'Longo', 'Ziper'),
(7, 'Alta', 'Alfaiataria', 'Longo', 'Botao'),
(8, 'Media', 'Flare', 'Longo', 'Ziper'),
(9, 'Alta', 'Pantalona', 'Longo', 'Ziper'),
(10, 'Media', 'Slim', 'Longo', 'Botao');


INSERT INTO Camisa
(Cod_produto, Tipo_gola, Tipo_manga, Tipo_abotoamento, Tipo_caimento)
VALUES
(11, 'Redonda', 'Curta', NULL, 'Regular'),
(12, 'Polo', 'Curta', 'Botoes', 'Slim'),
(13, 'Social', 'Longa', 'Botoes', 'Regular'),
(14, 'Padre', 'Longa', 'Botoes', 'Oversized'),
(15, 'Redonda', 'Curta', NULL, 'Oversized'),
(16, 'Social', 'Longa', 'Botoes', 'Regular'),
(17, 'V', 'Curta', NULL, 'Slim'),
(18, 'Social', 'Longa', 'Botoes', 'Slim'),
(19, 'V', 'Longa', 'Botoes', 'Regular'),
(20, 'Redonda', 'Curta', NULL, 'Oversized');


INSERT INTO pedidos
(Cod_pedido, Valor_pedido, Data, fk_Funcionario_Id, fk_Cliente_Cod_cliente)
VALUES
(1, 289.70, '2026-01-05', 1, 1),
(2, 569.50, '2026-01-12', 2, 2),
(3, 249.80, '2026-01-20', 3, 3),
(4, 339.60, '2026-02-03', 4, 4),
(5, 389.60, '2026-02-15', 5, 5),
(6, 309.70, '2026-02-25', 6, 6),
(7, 369.70, '2026-03-04', 7, 7),
(8, 709.50, '2026-03-18', 8, 8),
(9, 289.80, '2026-03-29', 9, 9),
(10, 379.60, '2026-04-07', 1, 10),
(11, 339.60, '2026-04-19', 2, 11),
(12, 369.70, '2026-05-02', 3, 12),
(13, 329.70, '2026-05-15', 4, 13),
(14, 649.50, '2026-05-28', 5, 1),
(15, 259.80, '2026-06-06', 6, 2),
(16, 459.60, '2026-06-17', 7, 3),
(17, 359.60, '2026-07-01', 8, 4),
(18, 329.70, '2026-07-14', 9, 5),
(19, 289.70, '2026-08-03', 1, 6),
(20, 569.50, '2026-08-21', 2, 7),
(21, 249.80, '2026-09-09', 3, 8),
(22, 339.60, '2026-10-11', 4, 9),
(23, 389.60, '2026-11-05', 5, 10),
(24, 309.70, '2026-11-22', 6, 11),
(25, 369.70, '2026-12-03', 7, 12);


INSERT INTO Itens_pedido
(Quantidade, Cod_pedido, Cod_produto)
VALUES
-- Pedido 1
(2, 1, 3),
(1, 1, 12),

-- Pedido 2
(3, 2, 6),
(1, 2, 13),

-- Pedido 3
(1, 3, 1),
(2, 3, 11),

-- Pedido 4
(2, 4, 4),
(1, 4, 15),

-- Pedido 5
(3, 5, 2),
(2, 5, 17),

-- Pedido 6
(1, 6, 5),
(2, 6, 16),

-- Pedido 7
(2, 7, 7),
(1, 7, 18),

-- Pedido 8
(3, 8, 8),
(2, 8, 14),

-- Pedido 9
(1, 9, 9),
(2, 9, 11),

-- Pedido 10
(2, 10, 10),
(1, 10, 13),

-- Pedido 11
(3, 11, 3),
(2, 11, 15),

-- Pedido 12
(1, 12, 6),
(2, 12, 12),

-- Pedido 13
(2, 13, 1),
(1, 13, 14),

-- Pedido 14
(3, 14, 4),
(2, 14, 18),

-- Pedido 15
(1, 15, 5),
(2, 15, 11),

-- Pedido 16
(2, 16, 7),
(1, 16, 16),

-- Pedido 17
(3, 17, 2),
(2, 17, 17),

-- Pedido 18
(1, 18, 8),
(2, 18, 12),

-- Pedido 19
(2, 19, 9),
(1, 19, 13),

-- Pedido 20
(3, 20, 10),
(2, 20, 14),

-- Pedido 21
(1, 21, 1),
(2, 21, 11),

-- Pedido 22
(2, 22, 6),
(1, 22, 15),

-- Pedido 23
(3, 23, 3),
(2, 23, 17),

-- Pedido 24
(1, 24, 5),
(2, 24, 16),

-- Pedido 25
(2, 25, 7),
(1, 25, 18);
