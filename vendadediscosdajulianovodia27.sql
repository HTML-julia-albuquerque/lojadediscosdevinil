create database db_revenda_julia;

create table discosdevinil(
	id serial primary key,
	nome_do_album varchar(100) not null,
	ano_de_producao char(4),
	preco numeric not null,
	cantor varchar(100) not null, 
	generomusical_id int not null,
	marca varchar(100) not null,
	foreign key (generomusical_id) references generomusical(id),
	last_update timestamp not null
);

create table generomusical(
	id serial primary key,
	nome_genero varchar(100),
	descricao text,
	principaiscantores text,
	last_update timestamp not null
);

create table usuario(
	id serial primary key,
	nome_completo varchar(100) not null,
	CPF char(14) not null unique check (CPF ~ '^[0-9]{3}\.[0-9]{3}\.[0-9]{3}-[0-9]{2}$'),
	email varchar(100) not null unique check (email like '%@%'),
	senha varchar(30) check (senha ~ '^(?=.*[a-z])(?=.*[A-Z])(?=.*[0-9])(?=.*[!@#\$%\^&\*]).{8,}$'),
	endereco_id int not null,
	foreign key (endereco_id) references endereco(id),
	last_update timestamp not null
);

create table endereco(
	id serial primary key,
	pais varchar(100) not null,
	estado char(2) not null,
	cidade varchar(100) not null,
	bairro varchar(100) not null,
	numero varchar(7) not null unique,
	cep char(9) not null unique,
	last_update timestamp not null
);

create table pedido(
pedido_id serial primary key,
valor numeric(10,2) not null,
realidazada_em timestamp not null,
status varchar(100) not null,
last_update timestamp not null
);

create table pedido_produto(
discosdevinil_id int,
pedido_id int,
primary key (discosdevinil_id, pedido_id),
last_update timestamp not null
);

INSERT INTO discosdevinil (nome_do_album, ano_de_producao, preco, cantor, generomusical_id, marca, last_update) VALUES
('Dark Side of the Moon', '1973', 199.90, 'Pink Floyd', 1, 'EMI', NOW()),
('Refazenda', '1975', 89.90, 'Gilberto Gil', 2, 'Philips', NOW()),
('Kind of Blue', '1959', 149.90, 'Miles Davis', 3, 'Columbia', NOW()),
('Thriller', '1982', 129.90, 'Michael Jackson', 4, 'Epic', NOW()),
('Legend', '1984', 99.90, 'Bob Marley', 5, 'Island Records', NOW()),
('O Mundo é um Moinho', '1976', 79.90, 'Cartola', 6, 'Discos Marcus Pereira', NOW()),
('To Pimp a Butterfly', '2015', 139.90, 'Kendrick Lamar', 7, 'Top Dawg', NOW()),
('Discovery', '2001', 119.90, 'Daft Punk', 8, 'Virgin', NOW()),
('Bang', '2015', 89.90, 'Anitta', 9, 'Warner Music', NOW()),
('Currents', '2015', 109.90, 'Tame Impala', 10, 'Modular', NOW());

INSERT INTO generomusical (nome_genero, descricao, principaiscantores, last_update) VALUES
('Rock Clássico', 'Guitarras marcantes e letras profundas dos anos 60 e 70', 'Led Zeppelin, The Beatles, Pink Floyd', NOW()),
('MPB', 'Música Popular Brasileira com raízes culturais profundas', 'Caetano Veloso, Gilberto Gil, Elis Regina', NOW()),
('Jazz', 'Improvisação e sofisticação musical', 'Miles Davis, John Coltrane, Ella Fitzgerald', NOW()),
('Pop', 'Hits comerciais e dançantes', 'Madonna, Michael Jackson, Dua Lipa', NOW()),
('Reggae', 'Ritmos caribenhos e mensagens sociais', 'Bob Marley, Alpha Blondy, Natiruts', NOW()),
('Samba', 'Ritmo brasileiro com raízes africanas', 'Zeca Pagodinho, Cartola, Martinho da Vila', NOW()),
('Hip Hop', 'Expressão urbana com batidas marcantes', 'Kendrick Lamar, Emicida, Tupac', NOW()),
('Eletrônica', 'Música feita com sintetizadores e batidas digitais', 'Daft Punk, Alok, Deadmau5', NOW()),
('Funk', 'Batidas aceleradas e letras irreverentes', 'Anitta, MC Kevinho, Ludmilla', NOW()),
('Indie', 'Estilo alternativo e experimental', 'Arctic Monkeys, Tame Impala, Cícero', NOW());

INSERT INTO usuario (nome_completo, CPF, email, senha, endereco_id, last_update) VALUES
('João Silva', '123.456.789-00', 'joao.silva@email.com', 'Joao@123!', 1, NOW()),
('Maria Oliveira', '987.654.321-00', 'maria.oliveira@email.com', 'Maria@456!', 2, NOW()),
('Carlos Souza', '111.222.333-44', 'carlos.souza@email.com', 'Carlo$789!', 3, NOW()),
('Ana Lima', '555.666.777-88', 'ana.lima@email.com', 'Ana@2023!', 4, NOW()),
('Fernanda Costa', '999.888.777-66', 'fernanda.costa@email.com', 'Fer@321!', 5, NOW()),
('Lucas Rocha', '444.333.222-11', 'lucas.rocha@email.com', 'Luca$456!', 6, NOW()),
('Juliana Mendes', '777.666.555-44', 'juliana.mendes@email.com', 'Juli@789!', 7, NOW()),
('Bruno Teixeira', '222.333.444-55', 'bruno.teixeira@email.com', 'Brun@123!', 8, NOW()),
('Camila Ribeiro', '666.555.444-33', 'camila.ribeiro@email.com', 'Cami@456!', 9, NOW()),
('Rafael Martins', '333.222.111-00', 'rafael.martins@email.com', 'Rafa@789!', 10, NOW());

INSERT INTO endereco (pais, estado, cidade, bairro, numero, cep, last_update) VALUES
('Brasil', 'RJ', 'Petrópolis', 'Centro', '101', '25680-000', NOW()),
('Brasil', 'SP', 'São Paulo', 'Pinheiros', '202', '05422-000', NOW()),
('Brasil', 'MG', 'Belo Horizonte', 'Savassi', '303', '30140-000', NOW()),
('Brasil', 'RS', 'Porto Alegre', 'Moinhos', '404', '90570-000', NOW()),
('Brasil', 'BA', 'Salvador', 'Barra', '505', '40140-000', NOW()),
('Brasil', 'PE', 'Recife', 'Boa Viagem', '606', '51020-000', NOW()),
('Brasil', 'PR', 'Curitiba', 'Batel', '707', '80420-000', NOW()),
('Brasil', 'CE', 'Fortaleza', 'Meireles', '808', '60170-000', NOW()),
('Brasil', 'DF', 'Brasília', 'Asa Sul', '909', '70390-000', NOW()),
('Brasil', 'AM', 'Manaus', 'Adrianópolis', '1001', '69057-000', NOW());

INSERT INTO pedido (valor, realidazada_em, status, last_update) VALUES
(199.90, NOW(), 'Processando', NOW()),
(89.90, NOW(), 'Enviado', NOW()),
(149.90, NOW(), 'Entregue', NOW()),
(129.90, NOW(), 'Cancelado', NOW()),
(99.90, NOW(), 'Processando', NOW()),
(79.90, NOW(), 'Enviado', NOW()),
(139.90, NOW(), 'Entregue', NOW()),
(119.90, NOW(), 'Processando', NOW()),
(89.90, NOW(), 'Enviado', NOW()),
(109.90, NOW(), 'Entregue', NOW());

INSERT INTO pedido_produto (discosdevinil_id, pedido_id, last_update) VALUES
(1, 1, NOW()),
(2, 2, NOW()),
(3, 3, NOW()),
(4, 4, NOW()),
(5, 5, NOW()),
(6, 6, NOW()),
(7, 7, NOW()),
(8, 8, NOW()),
(9, 9, NOW()),
(10, 10, NOW());

CREATE VIEW vw_discos_com_genero AS
SELECT 
    d.id AS disco_id,
    d.nome_do_album,
    d.ano_de_producao,
    d.preco,
    d.cantor,
    g.nome_genero,
    g.principaiscantores
FROM discosdevinil d
JOIN generomusical g ON d.generomusical_id = g.id;

CREATE VIEW vw_pedidos_com_discos AS
SELECT 
    p.pedido_id,
    p.valor,
    p.realidazada_em,
    p.status,
    d.nome_do_album,
    d.cantor,
    d.preco
FROM pedido p
JOIN pedido_produto pp ON p.pedido_id = pp.pedido_id
JOIN discosdevinil d ON pp.discosdevinil_id = d.id;

SELECT * FROM vw_discos_com_genero;

SELECT * FROM vw_pedidos_com_discos;

EXPLAIN SELECT * FROM discosdevinil WHERE cantor LIKE '%Gil%';
CREATE INDEX idx_cantor ON discosdevinil(cantor);
EXPLAIN SELECT * FROM discosdevinil WHERE cantor LIKE '%Gil%';

SELECT * FROM discosdevinil 
WHERE cantor LIKE 'T%';

EXPLAIN ANALYZE SELECT * FROM discosdevinil WHERE cantor LIKE 'T%';
CREATE INDEX idx_discos_cantor ON discosdevinil(cantor);
EXPLAIN ANALYZE SELECT * FROM discosdevinil WHERE cantor LIKE 'T%';



ALTER TABLE discosdevinil 
ALTER COLUMN cantor TYPE INT;

ALTER TABLE usuario 
ALTER COLUMN endereco_id TYPE varchar(300);

SELECT 
    d.nome_do_album,
    d.cantor,
    d.ano_de_producao,
    d.preco,
    g.nome_genero,
    g.descricao
FROM discosdevinil d
INNER JOIN generomusical g ON d.generomusical_id = g.id
ORDER BY d.nome_do_album;

SELECT 
    d.nome_do_album,
    d.cantor,
    d.ano_de_producao,
    d.preco,
    g.nome_genero,
    g.descricao
FROM discosdevinil d
RIGHT JOIN generomusical g ON d.generomusical_id = g.id
ORDER BY d.nome_do_album;

SELECT 
    d.nome_do_album,
    d.cantor,
    d.ano_de_producao,
    d.preco,
    g.nome_genero,
    g.descricao
FROM discosdevinil d
LEFT JOIN generomusical g ON d.generomusical_id = g.id
ORDER BY d.nome_do_album;

SELECT 
    u.nome_completo,
    u.email,
    u.CPF,
    e.pais,
    e.estado,
    e.cidade,
    e.bairro,
    e.numero,
    e.cep
FROM usuario u
INNER JOIN endereco e ON u.endereco_id = e.id
ORDER BY u.nome_completo;

SELECT 
    u.nome_completo,
    u.email,
    u.CPF,
    e.pais,
    e.estado,
    e.cidade,
    e.bairro,
    e.numero,
    e.cep
FROM usuario u
RIGHT JOIN endereco e ON u.endereco_id = e.id
ORDER BY u.nome_completo;

SELECT 
    u.nome_completo,
    u.email,
    u.CPF,
    e.pais,
    e.estado,
    e.cidade,
    e.bairro,
    e.numero,
    e.cep
FROM usuario u
LEFT JOIN endereco e ON u.endereco_id = e.id
ORDER BY u.nome_completo;

SELECT 
    d.nome_do_album,
    d.cantor,
    d.marca,
    g.nome_genero,
    g.principaiscantores
FROM discosdevinil d
INNER JOIN generomusical g ON d.generomusical_id = g.id
WHERE d.preco > 100;

SELECT 
    d.nome_do_album,
    d.cantor,
    d.marca,
    g.nome_genero,
    g.principaiscantores
FROM discosdevinil d
RIGHT JOIN generomusical g ON d.generomusical_id = g.id
WHERE d.preco > 100;

SELECT 
    d.nome_do_album,
    d.cantor,
    d.marca,
    g.nome_genero,
    g.principaiscantores
FROM discosdevinil d
LEFT JOIN generomusical g ON d.generomusical_id = g.id
WHERE d.preco > 100;

SELECT 
    p.pedido_id,
    p.valor,
    p.status,
    pp.discosdevinil_id
FROM pedido p
INNER JOIN pedido_produto pp ON p.pedido_id = pp.pedido_id;

SELECT 
    p.pedido_id,
    p.valor,
    p.status,
    pp.discosdevinil_id
FROM pedido p
RIGHT JOIN pedido_produto pp ON p.pedido_id = pp.pedido_id;

SELECT 
    p.pedido_id,
    p.valor,
    p.status,
    pp.discosdevinil_id
FROM pedido p
LEFT JOIN pedido_produto pp ON p.pedido_id = pp.pedido_id;

-- 1. Atualizar ano_de_producao para NULL em alguns discos
UPDATE discosdevinil 
SET ano_de_producao = NULL, last_update = NOW()
WHERE id IN (2, 5, 8);

-- 2. Atualizar descricao para NULL em alguns gêneros musicais
UPDATE generomusical 
SET descricao = NULL, last_update = NOW()
WHERE id IN (3, 6, 9);

-- 3. Atualizar senha para NULL em alguns usuários
UPDATE usuario 
SET senha = NULL, last_update = NOW()
WHERE id IN (1, 4, 7);

-- 4. Atualizar numero para NULL em alguns endereços
UPDATE endereco 
SET numero = NULL, last_update = NOW()
WHERE id IN (2, 5, 8);

-- 5. Atualizar status para NULL em alguns pedidos
UPDATE pedido 
SET status = NULL, last_update = NOW()
WHERE pedido_id IN (3, 6, 9);

-- Verificar os registros atualizados
SELECT * FROM discosdevinil WHERE ano_de_producao IS NULL;
SELECT * FROM generomusical WHERE descricao IS NULL;
SELECT * FROM usuario WHERE senha IS NULL;
SELECT * FROM endereco WHERE numero IS NULL;
SELECT * FROM pedido WHERE status IS NULL;