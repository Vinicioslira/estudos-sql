```sql
-- ============================================================
-- ESTUDOS SQL - PAÍSES E CIDADES
-- ============================================================

-- ============================================================
-- 1. CRIAÇÃO DA TABELA PAIS
-- ============================================================

CREATE TABLE pais (
    id INT PRIMARY KEY,
    nome VARCHAR(100),
    populacao INT,
    area INT
);

-- ============================================================
-- 2. INSERÇÃO DE DADOS NA TABELA PAIS
-- ============================================================

INSERT INTO pais (id, nome, populacao, area) VALUES
(1, 'Franca', 66000000, 64068),
(2, 'Alemanha', 80700000, 357000),
(3, 'Islandia', 393000, 103000),
(4, 'Polonia', 37400000, 312696),
(5, 'Grecia', 10400000, 131957),
(6, 'Sao Marino', 34000, 61),
(7, 'Cidade do Vaticano', 800, 1),
(10, 'Monaco', 39000, 2);

-- ============================================================
-- 3. CRIAÇÃO DA TABELA CIDADE
-- ============================================================

CREATE TABLE cidade (
    id INT PRIMARY KEY,
    nome VARCHAR(100),
    id_pais INT,
    populacao INT,
    classificacao INT,
    FOREIGN KEY (id_pais) REFERENCES pais(id)
);

-- ============================================================
-- 4. INSERÇÃO DE DADOS NA TABELA CIDADE
-- ============================================================

INSERT INTO cidade (id, nome, id_pais, populacao, classificacao) VALUES
(1, 'Paris', 1, 2243000, 5),
(101, 'Marselha', 1, 861000, 4),
(102, 'Lyon', 1, 515000, 4),

(2, 'Berlim', 2, 3460000, 3),
(103, 'Hamburgo', 2, 1844000, 4),
(104, 'Munique', 2, 1470000, 4),

(3, 'Varsovia', 4, 1790000, 4),
(105, 'Cracovia', 4, 779000, 3),

(6, 'Sao Marino', 6, 4500, 2),
(73, 'Cidade do Vaticano', 7, 800, 1),
(11, 'Monaco', 10, 39000, 2);

-- ============================================================
-- 5. SELECT - RECUPERAR TODAS AS COLUNAS DA TABELA PAIS
-- ============================================================

SELECT *
FROM pais;

-- ============================================================
-- 6. SELECT - RECUPERAR ID E NOME DA TABELA CIDADE
-- ============================================================

SELECT id, nome
FROM cidade;

-- ============================================================
-- 7. ORDER BY ASC - CIDADES ORDENADAS PELA CLASSIFICAÇÃO
-- ============================================================

SELECT nome, classificacao
FROM cidade
ORDER BY classificacao ASC;

-- ============================================================
-- 8. ORDER BY DESC - CIDADES ORDENADAS PELA CLASSIFICAÇÃO
-- ============================================================

SELECT nome, classificacao
FROM cidade
ORDER BY classificacao DESC;

-- ============================================================
-- 9. ALIAS - RENOMEANDO UMA COLUNA
-- ============================================================

SELECT nome AS nome_cidade
FROM cidade;

-- ============================================================
-- 10. ALIAS + JOIN - EXIBINDO CIDADE E PAÍS
-- ============================================================

SELECT
    ci.nome AS cidade,
    pa.nome AS pais
FROM cidade AS ci
INNER JOIN pais AS pa
    ON ci.id_pais = pa.id;

-- ============================================================
-- 11. WHERE - CIDADES COM CLASSIFICAÇÃO MAIOR QUE 3
-- ============================================================

SELECT nome, classificacao
FROM cidade
WHERE classificacao > 3;

-- ============================================================
-- 12. NOT IN - CIDADES QUE NÃO SÃO BERLIM NEM MADRID
-- ============================================================

SELECT nome
FROM cidade
WHERE nome NOT IN ('Berlim', 'Madrid');

-- ============================================================
-- 13. LIKE - CIDADES QUE COMEÇAM COM P OU TERMINAM COM S
-- ============================================================

SELECT nome
FROM cidade
WHERE nome LIKE 'P%'
   OR nome LIKE '%s';

-- ============================================================
-- 14. LIKE - EXEMPLO COM CARACTERE CURINGA
-- Procura nomes com exatamente uma letra antes de "ublin".
-- Exemplo: Dublin
-- ============================================================

SELECT nome
FROM cidade
WHERE nome LIKE '_ublin';

-- ============================================================
-- 15. BETWEEN - POPULAÇÃO ENTRE 500 MIL E 5 MILHÕES
-- ============================================================

SELECT nome, populacao
FROM cidade
WHERE populacao BETWEEN 500000 AND 5000000;

-- ============================================================
-- 16. IS NULL - CIDADES SEM CLASSIFICAÇÃO
-- ============================================================

SELECT nome
FROM cidade
WHERE classificacao IS NULL;

-- ============================================================
-- 17. IN - CIDADES DOS PAÍSES 1, 4, 7 OU 8
-- ============================================================

SELECT nome, id_pais
FROM cidade
WHERE id_pais IN (1, 4, 7, 8);

-- ============================================================
-- 18. INNER JOIN - CIDADES E SEUS RESPECTIVOS PAÍSES
-- ============================================================

SELECT
    ci.nome AS cidade,
    pa.nome AS pais
FROM cidade AS ci
INNER JOIN pais AS pa
    ON ci.id_pais = pa.id;

-- ============================================================
-- 19. LEFT JOIN - TODAS AS CIDADES E SEUS PAÍSES
-- ============================================================

SELECT
    ci.nome AS cidade,
    pa.nome AS pais
FROM cidade AS ci
LEFT JOIN pais AS pa
    ON ci.id_pais = pa.id;

-- ============================================================
-- 20. RIGHT JOIN - TODOS OS PAÍSES E SUAS CIDADES
-- ============================================================

SELECT
    ci.nome AS cidade,
    pa.nome AS pais
FROM cidade AS ci
RIGHT JOIN pais AS pa
    ON ci.id_pais = pa.id;

-- ============================================================
-- 21. COUNT - NÚMERO TOTAL DE CIDADES
-- ============================================================

SELECT COUNT(*) AS total_cidades
FROM cidade;

-- ============================================================
-- 22. COUNT DISTINCT - NÚMERO DE PAÍSES DISTINTOS
-- ============================================================

SELECT COUNT(DISTINCT id_pais) AS total_paises
FROM cidade;

-- ============================================================
-- 23. MIN E MAX - MENOR E MAIOR POPULAÇÃO DOS PAÍSES
-- ============================================================

SELECT
    MIN(populacao) AS menor_populacao,
    MAX(populacao) AS maior_populacao
FROM pais;

-- ============================================================
-- 24. SUM + GROUP BY - POPULAÇÃO TOTAL DAS CIDADES POR PAÍS
-- ============================================================

SELECT
    id_pais,
    SUM(populacao) AS populacao_total
FROM cidade
GROUP BY id_pais;

-- ============================================================
-- 25. AVG + GROUP BY + HAVING
-- MÉDIA DA CLASSIFICAÇÃO MAIOR QUE 3
-- ============================================================

SELECT
    id_pais,
    AVG(classificacao) AS media_classificacao
FROM cidade
GROUP BY id_pais
HAVING AVG(classificacao) > 3.0;
```
