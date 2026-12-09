-- U1 - UPDATE individual
-- Situação: a loja realizou um reajuste no preço do produto 1.
-- O valor do produto será aumentado em R$ 10,00.

-- ANTES: conferir o preço atual do produto 1
SELECT
    cod_produto,
    nome,
    valor
FROM produto
WHERE cod_produto = 1;

-- ATUALIZAÇÃO
UPDATE produto
SET valor = valor + 10.00
WHERE cod_produto = 1;

-- DEPOIS: conferir o novo preço
SELECT
    cod_produto,
    nome,
    valor
FROM produto
WHERE cod_produto = 1;


-- U2 - UPDATE de vários registros por condição
-- Situação: a loja decidiu reajustar em 5% os preços de todas
-- as camisas cadastradas.

-- ANTES: conferir os preços das camisas
SELECT
    p.cod_produto,
    p.nome,
    p.valor
FROM produto p
INNER JOIN camisa c
    ON p.cod_produto = c.cod_produto
ORDER BY p.cod_produto;

-- ATUALIZAÇÃO
UPDATE produto p
SET valor = ROUND(p.valor * 1.05, 2)
FROM camisa c
WHERE p.cod_produto = c.cod_produto;

-- DEPOIS: conferir os preços reajustados
SELECT
    p.cod_produto,
    p.nome,
    p.valor
FROM produto p
INNER JOIN camisa c
    ON p.cod_produto = c.cod_produto
ORDER BY p.cod_produto;


-- U3 - UPDATE com expressão e cálculo
-- Situação: a loja concedeu um aumento salarial de 5%
-- aos funcionários de código 1, 2 e 3.

-- ANTES: conferir os salários
SELECT
    id,
    nome,
    salario
FROM funcionario
WHERE id IN (1, 2, 3)
ORDER BY id;

-- ATUALIZAÇÃO
UPDATE funcionario
SET salario = ROUND(salario * 1.05, 2)
WHERE id IN (1, 2, 3);

-- DEPOIS: conferir os novos salários
SELECT
    id,
    nome,
    salario
FROM funcionario
WHERE id IN (1, 2, 3)
ORDER BY id;


-- D1 - DELETE de registro sem dependências
-- Situação: a loja decidiu remover o cliente 15 do cadastro.
-- Nos dados preparados, esse cliente não possui pedidos.

-- ANTES: conferir o cadastro do cliente
SELECT *
FROM cliente
WHERE cod_cliente = 15;

-- Conferir se existem pedidos vinculados ao cliente
SELECT *
FROM pedidos
WHERE fk_cliente_cod_cliente = 15;

-- EXCLUSÃO
DELETE FROM cliente
WHERE cod_cliente = 15;

-- DEPOIS: conferir se o cliente foi removido
SELECT *
FROM cliente
WHERE cod_cliente = 15;


-- D2 - DELETE com tratamento de dependência (ON DELETE CASCADE)
-- Situação: a loja decidiu remover o pedido 25.
-- Os itens associados a esse pedido serão excluídos
-- automaticamente pela chave estrangeira em cascata.

-- ANTES: conferir o pedido
SELECT *
FROM pedidos
WHERE cod_pedido = 25;

-- Conferir os itens vinculados ao pedido
SELECT *
FROM itens_pedido
WHERE cod_pedido = 25;

-- EXCLUSÃO DO PEDIDO
DELETE FROM pedidos
WHERE cod_pedido = 25;

-- DEPOIS: conferir se o pedido foi removido
SELECT *
FROM pedidos
WHERE cod_pedido = 25;

-- Conferir se os itens também foram removidos
SELECT *
FROM itens_pedido
WHERE cod_pedido = 25;


-- D3 - DELETE de produto sem vendas
-- Situação: a loja decidiu retirar o produto 19 do catálogo.
-- Nos dados preparados, esse produto nunca foi vendido.
-- A exclusão também removerá seu registro na tabela camisa,
-- devido à regra ON DELETE CASCADE.

-- ANTES: conferir o produto
SELECT *
FROM produto
WHERE cod_produto = 19;

-- Conferir sua classificação como camisa
SELECT *
FROM camisa
WHERE cod_produto = 19;

-- Conferir se existem itens de pedidos associados
SELECT *
FROM itens_pedido
WHERE cod_produto = 19;

-- EXCLUSÃO DO PRODUTO
DELETE FROM produto
WHERE cod_produto = 19;

-- DEPOIS: conferir se o produto foi removido
SELECT *
FROM produto
WHERE cod_produto = 19;

-- Conferir se o registro da subclasse também foi removido
SELECT *
FROM camisa
WHERE cod_produto = 19;
