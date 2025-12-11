-- Consulta 1: Funcionários com mais de 5 vendas realizadas
SELECT 
    f.Codigo,
    f.Nome AS Nome_Funcionario,
    COUNT(v.Codigo_venda) AS Total_Vendas
FROM FUNCIONARIO f
INNER JOIN VENDA v ON f.Codigo = v.Codigo_funcionario
GROUP BY f.Codigo, f.Nome
HAVING COUNT(v.Codigo_venda) > 5
ORDER BY Total_Vendas DESC;

-- Consulta 2: Clientes com maior valor total de compras por cidade
SELECT 
    c1.ID,
    c1.Nome AS Nome_Cliente,
    c1.Cidade,
    SUM(v1.Valor_total) AS Valor_Total_Compras
FROM CLIENTE c1
INNER JOIN VENDA v1 ON c1.ID = v1.ID_cliente
GROUP BY c1.ID, c1.Nome, c1.Cidade
HAVING SUM(v1.Valor_total) >= ALL (
    SELECT SUM(v2.Valor_total)
    FROM CLIENTE c2
    INNER JOIN VENDA v2 ON c2.ID = v2.ID_cliente
    WHERE c2.Cidade = c1.Cidade
    GROUP BY c2.ID
)
ORDER BY c1.Cidade, Valor_Total_Compras DESC;

-- Consulta 3: Clientes que fizeram compras mas não possuem cartão de fidelidade
SELECT 
    c.ID,
    c.Nome AS Nome_Cliente,
    COUNT(v.Codigo_venda) AS Total_Vendas
FROM CLIENTE c
INNER JOIN VENDA v ON c.ID = v.ID_cliente
WHERE EXISTS (
    SELECT 1 
    FROM VENDA v2 
    WHERE v2.ID_cliente = c.ID
)
AND NOT EXISTS (
    SELECT 1 
    FROM CARTAO_FIDELIDADE cf 
    WHERE cf.ID_cliente = c.ID
)
GROUP BY c.ID, c.Nome
ORDER BY Total_Vendas DESC;

-- Consulta 4: Clientes sem cartão de fidelidade ordenados por nome
SELECT 
    c.ID,
    c.Nome,
    c.Cidade,
    c.Bairro
FROM CLIENTE c
WHERE NOT EXISTS (
    SELECT 1 
    FROM CARTAO_FIDELIDADE cf 
    WHERE cf.ID_cliente = c.ID
)
ORDER BY c.Nome;

-- Consulta 5: Funcionários com total de vendas e tempo de trabalho (baseado na data de nascimento)
SELECT 
    f.Codigo,
    f.Nome AS Nome_Funcionario,
    COUNT(v.Codigo_venda) AS Total_Vendas,
    AVG(DATEDIFF(CURDATE(), f.Data_nascimento)) AS Dias_Vida
FROM FUNCIONARIO f
LEFT JOIN VENDA v ON f.Codigo = v.Codigo_funcionario
GROUP BY f.Codigo, f.Nome
ORDER BY Total_Vendas DESC;

-- Consulta 6: Clientes de bairros específicos com seus cartões de fidelidade
SELECT DISTINCT
    c.ID,
    c.Nome AS Nome_Cliente,
    c.Bairro,
    cf.Pontos
FROM CLIENTE c
INNER JOIN CARTAO_FIDELIDADE cf ON c.ID = cf.ID_cliente
WHERE c.Bairro IN ('Centro', 'Vila Madalena', 'Pinheiros', 'Jardins', 'Itaim Bibi')
ORDER BY c.Nome, cf.Pontos DESC;

-- Consulta 7: Clientes com telefones e total de compras
SELECT 
    c.ID,
    c.Nome AS Nome_Cliente,
    GROUP_CONCAT(DISTINCT t.Numero_telefone SEPARATOR ', ') AS Telefones,
    COUNT(DISTINCT v.Codigo_venda) AS Total_Compras
FROM CLIENTE c
LEFT JOIN TEL_CLIENTE t ON c.ID = t.ID_cliente
LEFT JOIN VENDA v ON c.ID = v.ID_cliente
GROUP BY c.ID, c.Nome
ORDER BY c.Nome;

-- Consulta 8: Funcionários por setor com quantidade de vendas
SELECT DISTINCT
    f.Codigo,
    f.Nome AS Nome_Funcionario,
    s.Nome AS Nome_Setor,
    COUNT(v.Codigo_venda) AS Vendas_Neste_Setor
FROM FUNCIONARIO f
INNER JOIN FUNCIONARIO_SETOR fs ON f.Codigo = fs.Codigo_funcionario
INNER JOIN SETOR s ON fs.Codigo_setor = s.Codigo
LEFT JOIN VENDA v ON f.Codigo = v.Codigo_funcionario
WHERE s.Nome IN ('Vendas', 'Atendimento', 'Marketing')
GROUP BY f.Codigo, f.Nome, s.Nome
ORDER BY f.Nome, s.Nome;

-- Consulta 9: Clientes com detalhes completos de endereço
SELECT 
    c.ID,
    c.Nome AS Nome_Cliente,
    c.Cidade,
    c.Bairro,
    c.Rua,
    c.Numero,
    COUNT(v.Codigo_venda) AS Total_Compras
FROM CLIENTE c
LEFT JOIN VENDA v ON c.ID = v.ID_cliente
GROUP BY c.ID, c.Nome, c.Cidade, c.Bairro, c.Rua, c.Numero
ORDER BY c.Nome;

-- Consulta 10: Clientes ordenados por total de compras
SELECT 
    c.ID,
    c.Nome AS Nome_Cliente,
    COUNT(v.Codigo_venda) AS Total_Compras
FROM CLIENTE c
LEFT JOIN VENDA v ON c.ID = v.ID_cliente
GROUP BY c.ID, c.Nome
ORDER BY Total_Compras DESC, c.Nome;

-- Consulta 11: Vendas com detalhes de cliente e funcionário
SELECT 
    v.Codigo_venda,
    v.Data_venda,
    v.Valor_total,
    c.Nome AS Nome_Cliente,
    f.Nome AS Nome_Funcionario
FROM VENDA v
LEFT JOIN CLIENTE c ON v.ID_cliente = c.ID
LEFT JOIN FUNCIONARIO f ON v.Codigo_funcionario = f.Codigo
ORDER BY v.Data_venda DESC, v.Valor_total DESC;

-- Consulta 12: Vendas do último ano
SELECT 
    v.Data_venda,
    c.Nome AS Nome_Cliente,
    c.Cidade,
    f.Nome AS Nome_Funcionario,
    v.Valor_total
FROM VENDA v
INNER JOIN CLIENTE c ON v.ID_cliente = c.ID
INNER JOIN FUNCIONARIO f ON v.Codigo_funcionario = f.Codigo
WHERE v.Data_venda >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
ORDER BY v.Data_venda DESC;

-- Consulta 13: Fornecedores com múltiplas compras
SELECT 
    f.CNPJ,
    f.Nome AS Nome_Fornecedor,
    COUNT(DISTINCT c.Codigo_compra) AS Total_Compras
FROM FORNECEDOR f
INNER JOIN COMPRA c ON f.CNPJ = c.CNPJ_fornecedor
WHERE c.Valor_total > 10000
GROUP BY f.CNPJ, f.Nome
HAVING COUNT(DISTINCT c.Codigo_compra) >= 2
ORDER BY f.Nome;

-- Consulta 14: Top 10 clientes por valor total de compras
SELECT 
    c.ID,
    c.Nome AS Nome_Cliente,
    cf.Pontos,
    SUM(v.Valor_total) AS Valor_Total_Compras
FROM CLIENTE c
INNER JOIN VENDA v ON c.ID = v.ID_cliente
LEFT JOIN CARTAO_FIDELIDADE cf ON c.ID = cf.ID_cliente
GROUP BY c.ID, c.Nome, cf.Pontos
ORDER BY Valor_Total_Compras DESC
LIMIT 10;

-- Consulta 15: Vendas por mês e ano
SELECT 
    DATE_FORMAT(v.Data_venda, '%Y-%m') AS Mes_Ano,
    COUNT(*) AS Total_Vendas,
    SUM(v.Valor_total) AS Valor_Total
FROM VENDA v
GROUP BY DATE_FORMAT(v.Data_venda, '%Y-%m')
ORDER BY Mes_Ano DESC, Valor_Total DESC;

-- Consulta 16: Funcionários com experiência (baseado na data de nascimento) e total de vendas
SELECT 
    f.Codigo,
    f.Nome AS Nome_Funcionario,
    f.Data_nascimento,
    DATEDIFF(CURDATE(), f.Data_nascimento) AS Dias_Vida,
    COUNT(v.Codigo_venda) AS Total_Vendas,
    COALESCE(SUM(v.Valor_total), 0) AS Valor_Total_Vendas
FROM FUNCIONARIO f
LEFT JOIN VENDA v ON f.Codigo = v.Codigo_funcionario
GROUP BY f.Codigo, f.Nome, f.Data_nascimento
ORDER BY Dias_Vida DESC, Total_Vendas DESC;

-- Consulta 17: Funcionários que trabalham em múltiplos setores
SELECT 
    f.Codigo,
    f.Nome AS Nome_Funcionario,
    COUNT(fs.Codigo_setor) AS Total_Setores,
    GROUP_CONCAT(s.Nome SEPARATOR ', ') AS Setores
FROM FUNCIONARIO f
INNER JOIN FUNCIONARIO_SETOR fs ON f.Codigo = fs.Codigo_funcionario
INNER JOIN SETOR s ON fs.Codigo_setor = s.Codigo
GROUP BY f.Codigo, f.Nome
HAVING COUNT(fs.Codigo_setor) > 1
ORDER BY Total_Setores DESC, f.Nome;

-- Consulta 18: Compras com detalhes de fornecedor e funcionário
SELECT 
    c.Codigo_compra,
    c.Data_compra,
    c.Valor_total,
    c.Numero_nota_fiscal,
    f.Nome AS Nome_Fornecedor,
    func.Nome AS Nome_Funcionario
FROM COMPRA c
INNER JOIN FORNECEDOR f ON c.CNPJ_fornecedor = f.CNPJ
INNER JOIN FUNCIONARIO func ON c.Codigo_funcionario = func.Codigo
ORDER BY c.Data_compra DESC, c.Valor_total DESC;

-- Consulta 19: Clientes com cartão de fidelidade e pontos acima da média
SELECT 
    c.ID,
    c.Nome AS Nome_Cliente,
    cf.Numero_cartao,
    cf.Pontos,
    cf.Data_emissao
FROM CLIENTE c
INNER JOIN CARTAO_FIDELIDADE cf ON c.ID = cf.ID_cliente
WHERE cf.Pontos > (
    SELECT AVG(Pontos) 
    FROM CARTAO_FIDELIDADE
)
ORDER BY cf.Pontos DESC, c.Nome;

-- Consulta 20: Fornecedores mais utilizados (por número de compras)
SELECT 
    f.CNPJ,
    f.Nome AS Nome_Fornecedor,
    f.Cidade,
    COUNT(c.Codigo_compra) AS Total_Compras,
    SUM(c.Valor_total) AS Valor_Total_Compras
FROM FORNECEDOR f
INNER JOIN COMPRA c ON f.CNPJ = c.CNPJ_fornecedor
GROUP BY f.CNPJ, f.Nome, f.Cidade
ORDER BY Total_Compras DESC, Valor_Total_Compras DESC;

