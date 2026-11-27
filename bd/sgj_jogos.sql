DROP DATABASE IF EXISTS sgj_jogos;

CREATE DATABASE sgj_jogos CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sgj_jogos;

CREATE TABLE tipo_usuario (
    id INT NOT NULL,
    modulo_administrativo VARCHAR(1) NOT NULL,
    modulo_catalogo VARCHAR(1) NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE usuario (
    id INT NOT NULL,
    nome VARCHAR(60) NOT NULL,
    email VARCHAR(100) NOT NULL,
    senha VARCHAR(128) NOT NULL,
    tipo_usuario_id INT NOT NULL,
    nascimento DATE,
    telefone VARCHAR(20),
    cep VARCHAR(10),
    uf VARCHAR(2),
    PRIMARY KEY (id),
    FOREIGN KEY (tipo_usuario_id) REFERENCES tipo_usuario(id)
);

CREATE TABLE genero (
    id INT NOT NULL,
    nome VARCHAR(45) NOT NULL,
    descricao VARCHAR(150),
    PRIMARY KEY (id)
);

CREATE TABLE plataforma (
    id INT NOT NULL,
    nome VARCHAR(45) NOT NULL,
    fabricante VARCHAR(45) NOT NULL,
    sigla VARCHAR(10) NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE jogo (
    id INT NOT NULL,
    titulo VARCHAR(100) NOT NULL,
    codigo_sku VARCHAR(20) NOT NULL,
    ano_lancamento INT NOT NULL,
    preco FLOAT NOT NULL,
    classificacao VARCHAR(5) NOT NULL,
    status VARCHAR(20) NOT NULL,
    genero_id INT NOT NULL,
    plataforma_id INT NOT NULL,
    usuario_id INT NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (genero_id) REFERENCES genero(id),
    FOREIGN KEY (plataforma_id) REFERENCES plataforma(id),
    FOREIGN KEY (usuario_id) REFERENCES usuario(id)
);

INSERT INTO tipo_usuario (id, modulo_administrativo, modulo_catalogo) VALUES (1, 'S', 'S');
INSERT INTO tipo_usuario (id, modulo_administrativo, modulo_catalogo) VALUES (2, 'N', 'S');
INSERT INTO tipo_usuario (id, modulo_administrativo, modulo_catalogo) VALUES (3, 'N', 'N');

-- ID 1 / senha: admin123
INSERT INTO usuario (id, nome, email, senha, tipo_usuario_id, nascimento, telefone, cep, uf)
VALUES (1, 'Administrador', 'admin@sgj.com', '44e50c0f77dd41fbd1c67c8f4895eb00a6274d6b288044268b963d895f66a84cc6bf4a1d54d38131af13b5ef5313c0e184e38f3ff48ad4230b7b1fba20fc653c', 1, '1995-05-15', '(16) 99999-0001', '14800-000', 'SP');

-- ID 2 / senha: jogos123
INSERT INTO usuario (id, nome, email, senha, tipo_usuario_id, nascimento, telefone, cep, uf)
VALUES (2, 'Operador Catalogo', 'operador@sgj.com', '8400f052b21dfe689de702f79792bb8ac0b1585bd40bfa1224828ad55a4a9ba94cdf410b63bb3b99dc10ddf6011fde1f0cbb350ecfeff2d6ae6b6ad801faf690', 2, '1999-09-20', '(16) 98888-0002', '14801-100', 'SP');

-- ID 3 / senha: 1234
INSERT INTO usuario (id, nome, email, senha, tipo_usuario_id, nascimento, telefone, cep, uf)
VALUES (3, 'Jogador Visitante', 'jogador@sgj.com', '26329434076f3fcec68948d23fb5a137fdabdfca5707a45bcd6259554eb43d870e454932a0268c2a673ba971df4083a6754ee0941069e232a2ba097b918180ba', 3, '2003-01-10', '(16) 97777-0003', '01001-000', 'SP');

INSERT INTO genero (id, nome, descricao) VALUES (1, 'FPS', 'Jogo de tiro em primeira pessoa');
INSERT INTO genero (id, nome, descricao) VALUES (2, 'Ação e aventura', 'Combina missões de história, confrontos, furtos e perseguições com exploração livre');
INSERT INTO genero (id, nome, descricao) VALUES (3, 'Indie', 'Produções independentes com foco criativo');

INSERT INTO plataforma (id, nome, fabricante, sigla) VALUES (1, 'Computador', 'PC / Steam', 'PC');
INSERT INTO plataforma (id, nome, fabricante, sigla) VALUES (2, 'PlayStation 5', 'Sony', 'PS5');
INSERT INTO plataforma (id, nome, fabricante, sigla) VALUES (3, 'Nintendo Switch', 'Nintendo', 'NSW');

INSERT INTO jogo (id, titulo, codigo_sku, ano_lancamento, preco, classificacao, status, genero_id, plataforma_id, usuario_id)
VALUES (1, 'Valorant', 'JOG-0001', 2020, 00.00, '12', 'Jogando', 1, 1, 1);

INSERT INTO jogo (id, titulo, codigo_sku, ano_lancamento, preco, classificacao, status, genero_id, plataforma_id, usuario_id)
VALUES (2, 'GTA VI', 'JOG-0002', 2026, 449.90, '18', 'Zerado', 2, 2, 1);

INSERT INTO jogo (id, titulo, codigo_sku, ano_lancamento, preco, classificacao, status, genero_id, plataforma_id, usuario_id)
VALUES (3, 'Hollow Knight', 'JOG-0003', 2017, 46.99, '10', 'Disponivel', 3, 3, 2);
