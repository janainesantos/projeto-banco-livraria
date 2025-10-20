-- =====================================================================
-- Projeto: Banco de Dados para Sistema de Livraria
-- Descrição: Script completo para criação, manipulação e consulta
--            de dados, incluindo CREATE, INSERT, SELECT, UPDATE e DELETE.
-- =====================================================================

-- Parte 1: Definição da Estrutura (DDL - Data Definition Language)
-- ---------------------------------------------------------------------

-- Tabela: Autores
-- Armazena os dados dos autores para evitar repetição na tabela de livros.
CREATE TABLE Autores (
    id_autor INT PRIMARY KEY AUTO_INCREMENT,
    nome_autor VARCHAR(255) NOT NULL,
    nacionalidade VARCHAR(100)
);

-- Tabela: Produtos (Livros)
-- Armazena informações sobre os livros disponíveis na loja.
CREATE TABLE Produtos (
    id_produto INT PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(255) NOT NULL,
    id_autor INT,
    preco DECIMAL(10, 2) NOT NULL,
    estoque INT NOT NULL,
    FOREIGN KEY (id_autor) REFERENCES Autores(id_autor)
);

-- Tabela: Pedidos
-- Armazena informações sobre os pedidos feitos.
CREATE TABLE Pedidos (
    id_pedido INT PRIMARY KEY AUTO_INCREMENT,
    data_pedido DATETIME NOT NULL,
    id_produto INT,
    quantidade INT NOT NULL,
    FOREIGN KEY (id_produto) REFERENCES Produtos(id_produto)
);


-- Parte 2: Inserção de Dados (DML - Data Manipulation Language)
-- ---------------------------------------------------------------------

-- Inserindo autores
INSERT INTO Autores (nome_autor, nacionalidade) VALUES
('J.R.R. Tolkien', 'Sul-africano'),
('Machado de Assis', 'Brasileiro'),
('George Orwell', 'Britânico'),
('J.K. Rowling', 'Britânico');

-- Inserindo produtos (livros)
INSERT INTO Produtos (titulo, id_autor, preco, estoque) VALUES
('O Senhor dos Anéis: A Sociedade do Anel', 1, 59.90, 50),
('Dom Casmurro', 2, 29.90, 100),
('1984', 3, 45.50, 75),
('Harry Potter e a Pedra Filosofal', 4, 35.00, 120);

-- Inserindo pedidos
INSERT INTO Pedidos (data_pedido, id_produto, quantidade) VALUES
('2025-10-20 10:30:00', 1, 2),
('2025-10-19 14:00:00', 3, 1),
('2025-10-21 09:15:00', 2, 5);


-- Parte 3: Manipulação e Consulta de Dados (DML)
-- ---------------------------------------------------------------------

-- Exemplo 1: Atualização (UPDATE)
-- Atualizar o preço do livro '1984'.
UPDATE Produtos
SET preco = 49.99
WHERE id_produto = 3;


-- Exemplo 2: Remoção (DELETE)
-- Remover um autor que ainda não tem livros cadastrados (para exemplificar)
INSERT INTO Autores (nome_autor, nacionalidade) VALUES ('Autor a ser removido', 'N/A');
DELETE FROM Autores
WHERE nome_autor = 'Autor a ser removido';


-- Exemplo 3: Consultas (SELECT)

-- a) Selecionar todos os livros com seus respectivos autores
SELECT
    p.titulo,
    a.nome_autor,
    p.preco,
    p.estoque
FROM Produtos p
JOIN Autores a ON p.id_autor = a.id_autor;

-- b) Selecionar todos os pedidos, mostrando o título do livro e a data
SELECT
    ped.id_pedido,
    prod.titulo,
    ped.quantidade,
    ped.data_pedido
FROM Pedidos ped
JOIN Produtos prod ON ped.id_produto = prod.id_produto
ORDER BY ped.data_pedido DESC;

-- c) Selecionar livros com preço acima de R$ 40,00
SELECT titulo, preco FROM Produtos WHERE preco > 40.00;

-- Fim do script.

