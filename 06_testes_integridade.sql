-- 06_testes_integridade.sql
-- Testes de integridade - Loja de roupas

-- T1, duplicidade de chave primaria
-- Esperado: rejeitar funcionario com ID ja cadastrado.
INSERT INTO funcionario (id, nome, salario, sexo)
VALUES (1, 'Funcionario Duplicado', 2500.00, 'M');

-- Observado (esperado): erro de chave primaria duplicada.
-- DETALHE: Chave (id)=(1) ja existe.


-- T2, referencia a funcionario inexistente
-- Esperado: rejeitar produto associado a funcionario inexistente.
INSERT INTO produto
    (cod_produto, fornecedor, valor, disponibilidade_estoque,
     tamanho, nome, fk_funcionario_id)
VALUES
    (999, 'Fornecedor Teste', 80.00, TRUE,
     'M', 'Produto Teste', 999999);

-- Observado (esperado): erro de chave estrangeira.
-- DETALHE: Chave (fk_funcionario_id)=(999999)
-- nao esta presente na tabela funcionario.


-- T3, ausencia de valor obrigatorio
-- Esperado: rejeitar funcionario sem nome.
INSERT INTO funcionario (id, nome, salario, sexo)
VALUES (999, NULL, 2000.00, 'M');

-- Observado (esperado): violacao da restricao NOT NULL
-- na coluna nome da tabela funcionario.


-- T4, violacao de CHECK no salario
-- Esperado: rejeitar salario negativo.
INSERT INTO funcionario (id, nome, salario, sexo)
VALUES (998, 'Funcionario Teste', -500.00, 'M');

-- Observado (esperado): violacao da restricao
-- chk_funcionario_salario.


-- FIM DOS TESTES
