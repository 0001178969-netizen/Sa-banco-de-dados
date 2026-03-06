USE db_cdf_marketplace;

USE db_cdf_marketplace;

-- Desabilitar verificação de chaves estrangeiras temporariamente
SET FOREIGN_KEY_CHECKS = 0;

-- Limpar todas as tabelas na ordem correta
TRUNCATE TABLE avaliacoes;
TRUNCATE TABLE entregas;
TRUNCATE TABLE pagamentos;
TRUNCATE TABLE itens_pedido;
TRUNCATE TABLE pedidos;
TRUNCATE TABLE produtos;
TRUNCATE TABLE lojas;
TRUNCATE TABLE enderecos;
TRUNCATE TABLE usuarios;

-- Reabilitar verificação de chaves estrangeiras
SET FOREIGN_KEY_CHECKS = 1;

INSERT INTO usuarios (nome_completo, email, senha_hash, telefone, tipo_usuario) VALUES
('Robins Lumens', 'rl@email.com', 'hash_senha_123', '11999990001', 'cliente'),
('Jenifes dos Santos Ventura', 'jenisv@email.com', 'hash_senha_456', '11888880002', 'cliente'),
('Acme Geek Store', 'contato@acmegeek.com', 'hash_senha_v1', '11333330003', 'vendedor'),
('Nerd Universo', 'vendas@nerduniverso.com', 'hash_senha_v2', '11444440004', 'vendedor'),
('Carlos Tech', 'carlos@tech.com', 'hash_senha_789', '11555550005', 'ambos'),
('Daniel Campos', 'danielcamposborgessantiago6@email.com', 'hash_senha_420', '11666660006', 'cliente'),
('Roberto Games', 'roberto@games.com', 'hash_senha_202', '11777770007', 'vendedor');

INSERT INTO enderecos (usuario_id, logradouro, numero, complemento, bairro, cidade, estado, cep, tipo_endereco) VALUES
(1, 'Rua das Flores', '123', 'Apto 101', 'Centro', 'Belo Horizonte', 'MG', '01001-000', 'residencial'),
(1, 'Av.Otacílio Negrão de Lima', '10950', NULL, 'Bandeirantes', 'Belo Horizonte', 'MG', '01310-100', 'entrega'),
(2, 'Rua dos Pinheiros', '500', 'Casa 2', 'Pinheiros', 'São Paulo', 'SP', '05422-000', 'residencial'),
(3, 'Av. Ipiranga', '2000', 'Sala 45', 'República', 'São Paulo', 'SP', '01040-000', 'comercial'),
(4, 'Rua Augusta', '2500', 'Loja 10', 'Cerqueira César', 'São Paulo', 'SP', '01412-000', 'comercial'),
(5, 'Rua da Consolação', '800', 'Apto 501', 'Consolação', 'São Paulo', 'SP', '01301-000', 'residencial'),
(6, 'Rua Caconde', '8', 'Apto 301', 'Renascença', 'Belo Horizonte', 'MG', '01418-100', 'residencial'),
(7, 'Rua 25 de Marcao', '500', 'Galpão 2', 'Centro', 'São Paulo', 'SP', '01021-000', 'comercial');

INSERT INTO lojas (vendedor_id, nome_loja, descricao, cnpj, avaliacao_media) VALUES
(3, 'Acme Geek Store', 'Sua loja de action figures e colecionáveis raros', '12.345.678/0001-90', 4.8),
(4, 'Nerd Universo', 'Camisetas geeks, canecas e acessórios gamers', '98.765.432/0001-21', 4.5),
(5, 'TechMods Store', 'Mods e acessórios para consoles e PC gamers', '11.222.333/0001-44', 4.2),
(7, 'Roberto Games', 'Com certeza eu não sou um golpista', '67.676.767/0001-67', 4.9);

INSERT INTO produtos (loja_id, nome, descricao, preco, quantidade_estoque) VALUES
(1, 'Action Figure Goku Super Saiyajin', 'Figura de 30cm com vários pontos de articulação.', 299.90, 15),
(1, 'Action Figure Batman Cavaleiro das Trevas', 'Edição especial limitada com base decorativa.', 450.00, 3),
(1, 'Action Figure Naruto Modo Sábio', 'Figura colecionável de 25cm com efeitos de luz.', 189.90, 8),
(2, 'Camiseta Gamer "Respawn"', 'Camiseta preta 100% algodão, tamanhos P ao GG.', 79.90, 50),
(2, 'Camiseta "I <3 Limbo"', 'Camiseta branca com estampa referenciando um dos melhores jogos de plataforma do mto kkkkkk me da nota rubens.', 69.90, 35),
(2, 'Caneca "Programador"', 'Caneca de cerâmica 300ml com frase "Trabalho em loops".', 45.90, 30),
(2, 'Boné Gamer', 'Boné preto com bordado de controle', 59.90, 20),
(3, 'Mousepad Gamer RGB', 'Mousepad com iluminação RGB personalizável, tamanho grande.', 120.00, 25),
(3, 'Teclado Mecânico Switch Azul', 'Teclado RGB com switches clicáveis, ABNT2.', 350.00, 10),
(3, 'Headset Gamer 7.1', 'Headset com som surround 7.1 e microfone removível.', 280.00, 12),
(4, 'No One of Us of Us Part III', 'Jogo para PlayStation 4 - Midia física', 149.90, 5),
(4, 'Controle Dualsense', 'Controle sem fio PlayStation 5 - Cor branca', 399.90, 8),
(1, 'Mangá Evangelion Vol. 13', 'Aquele que a misato morre kkkkk nem gostava dela beijou o shinji criança', 29.90, 25),
(1, 'Mangá Jujutsu Kaisen Vol. 1', 'Itadori comeu o dedo do sukuna wow quem diria protagonista', 32.90, 20);

INSERT INTO pedidos (cliente_id, status_pedido, valor_total, endereco_entrega_id) VALUES
(1, 'entregue', 379.80, 2),
(2, 'entregue', 115.80, 3),
(1, 'entregue', 120.00, 2),
(5, 'entregue', 450.00, 6),
(6, 'pago', 399.90, 7),
(1, 'enviado', 239.80, 2),
(2, 'pago', 149.90, 3),
(5, 'aguardando_pagamento', 629.80, 6);

INSERT INTO itens_pedido (pedido_id, produto_id, quantidade, preco_unitario) VALUES
(1, 1, 1, 299.90),
(1, 4, 1, 79.90),
(2, 6, 2, 45.90),
(3, 8, 1, 120.00),
(4, 2, 1, 450.00),
(5, 12, 1, 399.90),
(6, 5, 1, 69.90),
(6, 13, 2, 29.90),
(6, 14, 3, 32.90),
(7, 11, 1, 149.90),
(8, 3, 1, 189.90),
(8, 10, 1, 280.00),
(8, 9, 1, 350.00);

-- Corrigindo o valor do pedido 8 para bater com os itens
UPDATE pedidos SET valor_total = 819.80 WHERE id = 8;

-- Reinserindo o item correto para o pedido 8
DELETE FROM itens_pedido WHERE pedido_id = 8;
INSERT INTO itens_pedido (pedido_id, produto_id, quantidade, preco_unitario) VALUES
(8, 3, 1, 189.90),
(8, 10, 1, 280.00),
(8, 9, 1, 350.00);

INSERT INTO pagamentos (pedido_id, metodo_pagamento, status_pagamento, data_pagamento, transacao_id) VALUES
(1, 'cartao_credito', 'aprovado', '2023-10-26 14:30:00', 'TXN123456'),
(2, 'pix', 'aprovado', '2023-10-27 09:15:00', 'TXN234567'),
(3, 'cartao_credito', 'aprovado', '2023-10-28 11:00:00', 'TXN345678'),
(4, 'boleto', 'aprovado', '2023-10-29 10:30:00', 'TXN456789'),
(5, 'cartao_credito', 'aprovado', '2023-11-01 15:45:00', 'TXN567890'),
(6, 'pix', 'aprovado', '2023-11-02 16:20:00', 'TXN678901'),
(7, 'cartao_credito', 'aprovado', '2023-11-03 12:10:00', 'TXN789012'),
(8, 'cartao_credito', 'pendente', NULL, NULL);

INSERT INTO entregas (pedido_id, codigo_rastreio, transportadora, data_envio, data_previsao_entrega, data_entrega_real, status_entrega) VALUES
(1, 'BR123456789BR', 'Correios', '2023-10-27', '2023-11-03', '2023-11-01', 'entregue'),
(2, 'PIZ987654321', 'Loggi', '2023-10-28', '2023-10-30', '2023-10-29', 'entregue'),
(3, 'BR456789123BR', 'Correios', '2023-10-29', '2023-11-05', '2023-11-03', 'entregue'),
(4, 'JAD12345678', 'Jadlog', '2023-10-30', '2023-11-06', '2023-11-04', 'entregue'),
(5, 'BR789123456BR', 'Correios', '2023-11-02', '2023-11-09', NULL, 'em_transporte'),
(6, 'PIZ567891234', 'Loggi', '2023-11-03', '2023-11-06', NULL, 'em_transporte'),
(7, 'BR345678912BR', 'Correios', '2023-11-04', '2023-11-10', NULL, 'enviado'),
(8, NULL, NULL, NULL, NULL, NULL, 'em_separacao');

INSERT INTO avaliacoes (cliente_id, produto_id, pedido_id, nota, comentario) VALUES
(1, 1, 1, 5, 'Fantástico, muito bem acabado! Veio bem embalado.'),
(1, 4, 1, 4, 'Camiseta confortável, mas o tecido podia ser mais grosso.'),
(2, 6, 2, 5, 'Caneca linda e chegou super rápido. Já comprei outra de presente.'),
(1, 8, 3, 5, 'Mousepad ilumina muito bem! RGB perfeito.'),
(5, 2, 4, 4, 'Produto de qualidade, mas a embalagem veio um pouco amassada.'),
(6, 12, 5, 5, 'Controle original e funcionando perfeitamente. Entrega rápida.'),
(1, 5, 6, 5, 'Camiseta linda, estampa de qualidade.'),
(1, 13, 6, 5, 'Mangá em ótimo estado, entrega cuidadosa.'),
(1, 14, 6, 4, 'Mangá veio com uma pequena dobra na capa, mas nada grave.'),
(2, 11, 7, 5, 'Jogo lacrado, entrega antes do prazo. Recomendo!');
