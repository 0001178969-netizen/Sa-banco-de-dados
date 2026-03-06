USE db_cdf_marketplace;

CREATE OR REPLACE VIEW vw_produtos_disponiveis AS
SELECT
    p.id AS produto_id,
    p.nome AS nome_produto,
    p.descricao,
    p.preco,
    p.quantidade_estoque,
    p.categoria,
    l.nome_loja,
    l.id AS loja_id
FROM produtos p
INNER JOIN lojas l ON p.loja_id = l.id
WHERE p.quantidade_estoque > 0;

CREATE OR REPLACE VIEW vw_pedidos_detalhados AS
SELECT
    ped.id AS pedido_id,
    u.nome_completo AS nome_cliente,
    u.email,
    u.id AS cliente_id,
    ped.data_pedido,
    ped.status_pedido,
    ped.valor_total,
    pag.metodo_pagamento,
    pag.status_pagamento,
    ent.codigo_rastreio,
    ent.status_entrega,
    ent.transportadora
FROM pedidos ped
INNER JOIN usuarios u ON ped.cliente_id = u.id
LEFT JOIN pagamentos pag ON ped.id = pag.pedido_id
LEFT JOIN entregas ent ON ped.id = ent.pedido_id;

CREATE OR REPLACE VIEW vw_ranking_vendas_produtos AS
SELECT
    prod.id AS produto_id,
    prod.nome AS nome_produto,
    prod.categoria,
    l.nome_loja,
    l.id AS loja_id,
    COUNT(DISTINCT ip.pedido_id) AS total_pedidos,
    SUM(ip.quantidade) AS total_unidades_vendidas,
    SUM(ip.quantidade * ip.preco_unitario) AS receita_total_gerada,
    AVG(ip.preco_unitario) AS preco_medio
FROM itens_pedido ip
INNER JOIN produtos prod ON ip.produto_id = prod.id
INNER JOIN lojas l ON prod.loja_id = l.id
GROUP BY prod.id, prod.nome, prod.categoria, l.nome_loja, l.id
ORDER BY total_unidades_vendidas DESC;

CREATE OR REPLACE VIEW vw_avaliacoes_recentes AS
SELECT
    av.id AS avaliacao_id,
    av.data_avaliacao,
    u.nome_completo AS nome_cliente,
    u.id AS cliente_id,
    p.nome AS nome_produto,
    p.id AS produto_id,
    av.nota,
    av.comentario,
    l.nome_loja
FROM avaliacoes av
INNER JOIN usuarios u ON av.cliente_id = u.id
INNER JOIN produtos p ON av.produto_id = p.id
INNER JOIN lojas l ON p.loja_id = l.id
ORDER BY av.data_avaliacao DESC
LIMIT 50;

CREATE OR REPLACE VIEW vw_faturamento_mensal_loja AS
SELECT
    l.id AS loja_id,
    l.nome_loja,
    YEAR(ped.data_pedido) AS ano,
    MONTH(ped.data_pedido) AS mes,
    DATE_FORMAT(ped.data_pedido, '%Y-%m') AS ano_mes,
    SUM(ip.quantidade * ip.preco_unitario) AS faturamento_bruto,
    COUNT(DISTINCT ped.id) AS total_pedidos,
    SUM(ip.quantidade) AS total_itens_vendidos
FROM itens_pedido ip
INNER JOIN pedidos ped ON ip.pedido_id = ped.id
INNER JOIN produtos prod ON ip.produto_id = prod.id
INNER JOIN lojas l ON prod.loja_id = l.id
INNER JOIN pagamentos pag ON ped.id = pag.pedido_id
WHERE pag.status_pagamento = 'aprovado'
GROUP BY l.id, l.nome_loja, YEAR(ped.data_pedido), MONTH(ped.data_pedido), DATE_FORMAT(ped.data_pedido, '%Y-%m')
ORDER BY ano DESC, mes DESC, faturamento_bruto DESC;

CREATE OR REPLACE VIEW vw_produtos_baixo_estoque AS
SELECT
    p.id AS produto_id,
    p.nome AS nome_produto,
    p.quantidade_estoque,
    p.categoria,
    l.nome_loja,
    l.vendedor_id
FROM produtos p
INNER JOIN lojas l ON p.loja_id = l.id
WHERE p.quantidade_estoque < 10
ORDER BY p.quantidade_estoque ASC;

CREATE OR REPLACE VIEW vw_resumo_lojas AS
SELECT
    l.id AS loja_id,
    l.nome_loja,
    l.cnpj,
    l.avaliacao_media,
    COUNT(DISTINCT p.id) AS total_produtos,
    COUNT(DISTINCT ped.id) AS total_pedidos_recebidos,
    u.nome_completo AS vendedor_nome,
    u.email AS vendedor_email
FROM lojas l
INNER JOIN usuarios u ON l.vendedor_id = u.id
LEFT JOIN produtos p ON l.id = p.loja_id
LEFT JOIN itens_pedido ip ON p.id = ip.produto_id
LEFT JOIN pedidos ped ON ip.pedido_id = ped.id
GROUP BY l.id, l.nome_loja, l.cnpj, l.avaliacao_media, u.nome_completo, u.email;