SET NAMES utf8mb4;

DROP DATABASE IF EXISTS conectadoa;
CREATE DATABASE conectadoa CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE conectadoa;

-- 1. Tabela Usuario
CREATE TABLE usuario (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    senha_hash VARCHAR(255) NOT NULL,
    perfil ENUM('admin', 'operador', 'voluntario') NOT NULL DEFAULT 'operador',
    ativo BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

-- 2. Tabela Doador
CREATE TABLE doador (
    id_doador INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    cpf VARCHAR(14) UNIQUE,
    email VARCHAR(100) UNIQUE,
    telefone VARCHAR(20),
    data_cadastro DATE NOT NULL DEFAULT (CURRENT_DATE),
    ativo BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

-- 3. Tabela Doacao (Relacionamento 1:N com Doador)
CREATE TABLE doacao (
    id_doacao INT AUTO_INCREMENT PRIMARY KEY,
    id_doador INT NOT NULL,
    data_doacao DATE NOT NULL,
    descricao TEXT,
    status ENUM('pendente', 'recebida', 'entregue', 'cancelada') NOT NULL DEFAULT 'pendente',
    data_entrega DATE,
    data_criacao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_doacao_doador
        FOREIGN KEY (id_doador) REFERENCES doador(id_doador)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 4. Tabela Categoria
CREATE TABLE categoria (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(80) NOT NULL UNIQUE,
    descricao TEXT,
    ativo BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

-- 5. Tabela Item (Relacionamento 1:N com Categoria)
CREATE TABLE item (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    id_categoria INT NOT NULL,
    nome VARCHAR(150) NOT NULL,
    quantidade INT NOT NULL DEFAULT 0 CHECK (quantidade >= 0),
    prioridade ENUM('baixa', 'media', 'alta', 'urgente') NOT NULL DEFAULT 'media',
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT fk_item_categoria
        FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 6. Tabela Associativa Doacao_Item (Relacionamento N:N entre Doacao e Item)
CREATE TABLE doacao_item (
    id_doacao INT NOT NULL,
    id_item INT NOT NULL,
    quantidade INT NOT NULL CHECK (quantidade > 0),
    data_adicao DATE NOT NULL DEFAULT (CURRENT_DATE),
    PRIMARY KEY ('id doacao', 'id item');
    CONSTRAINT fk_doacao_item_doacao
        FOREIGN KEY (id_doacao) REFERENCES doacao(id_doacao)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_doacao_item_item
        FOREIGN KEY (id_item) REFERENCES item(id_item)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;