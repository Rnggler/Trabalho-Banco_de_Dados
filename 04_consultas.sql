-- Q01
SELECT
    cod_produto,
    nome,
    fornecedor,
    tamanho,
    valor
FROM produto
WHERE disponibilidade_estoque = TRUE
  AND valor > 100.00;


-- Q02

SELECT
    cod_produto,
    nome,
    valor
FROM produto
WHERE cod_produto IN (
    SELECT cod_produto
    FROM itens_pedido
);



--Q03

SELECT
    SUM(valor_pedido) AS valor_total_periodo
FROM pedidos
WHERE data BETWEEN '2026-01-01' AND '2026-06-30';


--Q04

SELECT
    cod_cliente,
    nome,
    telefone,
    email
FROM cliente
WHERE email IS NULL
   OR telefone IS NULL;


--Q05


SELECT
    cod_produto,
    nome,
    tamanho,
    valor
FROM produto
WHERE disponibilidade_estoque = TRUE
ORDER BY valor DESC
LIMIT 5;


-- Q06


SELECT
    c.cod_cliente,
    c.nome AS cliente,
    p.cod_pedido,
    p.data,
    f.id AS id_funcionario,
    f.nome AS funcionario
FROM pedidos p
INNER JOIN cliente c
    ON p.fk_cliente_cod_cliente = c.cod_cliente
INNER JOIN funcionario f
    ON p.fk_funcionario_id = f.id
ORDER BY p.cod_pedido;


-- Q07


SELECT
    p.cod_produto,
    p.nome,
    p.valor,
    p.tamanho,
    c.tipo_cintura,
    c.tipo_modelagem,
    c.comprimento,
    c.tipo_fechamento
FROM produto p
INNER JOIN calca c
    ON p.cod_produto = c.cod_produto
ORDER BY p.cod_produto;

-- Q08


SELECT
    c.cod_cliente,
    c.nome AS cliente,
    p.cod_pedido,
    p.data
FROM cliente c
LEFT JOIN pedidos p
    ON c.cod_cliente = p.fk_cliente_cod_cliente
ORDER BY c.cod_cliente;


-- Q09


SELECT
    f.id,
    f.nome AS funcionario,
    COUNT(p.cod_pedido) AS quantidade_pedidos,
    COALESCE(SUM(p.valor_pedido), 0) AS valor_total_vendas
FROM funcionario f
LEFT JOIN pedidos p
    ON f.id = p.fk_funcionario_id
GROUP BY f.id, f.nome
ORDER BY valor_total_vendas DESC;


-- Q10


SELECT
    categoria,
    COUNT(*) AS quantidade_produtos,
    AVG(valor) AS preco_medio
FROM (
    SELECT
        'Calça' AS categoria,
        p.valor
    FROM produto p
    INNER JOIN calca c
        ON p.cod_produto = c.cod_produto

    UNION ALL

    SELECT
        'Camisa' AS categoria,
        p.valor
    FROM produto p
    INNER JOIN camisa c
        ON p.cod_produto = c.cod_produto
) AS produtos_por_categoria
GROUP BY categoria
ORDER BY categoria;


--Q11


SELECT
    f.id,
    f.nome AS funcionario,
    COUNT(p.cod_pedido) AS quantidade_pedidos
FROM funcionario f
INNER JOIN pedidos p
    ON f.id = p.fk_funcionario_id
GROUP BY f.id, f.nome
HAVING COUNT(p.cod_pedido) > 2
ORDER BY quantidade_pedidos DESC;


--Q12


SELECT
    p.cod_produto,
    p.nome,
    p.valor,
    SUM(ip.quantidade) AS quantidade_vendida
FROM produto p
INNER JOIN itens_pedido ip
    ON p.cod_produto = ip.cod_produto
WHERE p.valor > (
    SELECT AVG(valor)
    FROM produto
)
GROUP BY
    p.cod_produto,
    p.nome,
    p.valor
HAVING SUM(ip.quantidade) > 0
ORDER BY quantidade_vendida DESC;
