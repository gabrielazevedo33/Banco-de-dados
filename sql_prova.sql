CREATE DATABASE db_loja_pascotto;
USE db_loja_pascotto;

CREATE TABLE fornecedores (
id INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR (50) NOT NULL,
cnpj VARCHAR (20) NOT NULL,
telefone INT (16) NOT NULL,
cpf VARCHAR (15) NOT NULL
);

CREATE TABLE produtos (
id INT AUTO_INCREMENT PRIMARY KEY,
fornecedor_id INT NOT NULL,
nome VARCHAR (50) NOT NULL,
preco DECIMAL (10,2) NOT NULL,
quantidade_estoque INT,
 FOREIGN KEY (fornecedor_id) REFERENCES fornecedores (id)
);

CREATE TABLE colaborador (
id INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR (50) NOT NULL,
cargo VARCHAR (60) NOT NULL,
salario DECIMAL (20,5) NOT NULL 
);


CREATE TABLE pedidos (
id INT AUTO_INCREMENT PRIMARY KEY,
funcionario_id INT NOT NULL,
produto_id INT NOT NULL,
data DATE NOT NULL,
quantidade INT NOT NULL,
FOREIGN KEY (funcionario_id) REFERENCES colaborador (id),
FOREIGN KEY (produto_id) REFERENCES produtos (id)
);


ALTER TABLE fornecedores ADD COLUMN email VARCHAR (40);

CREATE TABLE categorias (
id INT AUTO_INCREMENT PRIMARY KEY,
nome_categoria VARCHAR (40)
);

ALTER TABLE produtos ADD COLUMN categoria_id INT;

ALTER TABLE produtos ADD  foreign key  (categoria_id) REFERENCES categorias (id);


INSERT INTO fornecedores (nome, cnpj, telefone, cpf, email) VALUES

('juninho', '11124567', '119897654098', '11122233344', 'junin12@gmail.com'),
('Waldi', '99887655', '118877655543', '99988877766', 'waldisao13@gmail.com'),
('Jurema', '99987635', '111098767', '22222222288', 'jureminha14@gmail.com');
 
 SELECT * FROM fornecedores;
 
 
INSERT INTO categorias (nome_categoria) VALUES
('alimento'),
('limpeza'),
('veiculo');

SELECT * FROM categorias;
 
 INSERT INTO produtos (nome, preco, quantidade_estoque, categoria_id) VALUES
 ('Guarana Antartica', '11,5', 100, 'alimento'),
 ('Sabão em pó', '2,99', 300, 'limpeza'),
 ('Bicicleta aro 20', '500,00', 250, 'veiculo') ;
 
 INSERT INTO colaborador (nome, cargo, salario, colaborador_id) VALUES
 
('José Pereira', 'Estoquista', '1200.00', 1),
('Miguel cardoso', 'Caixa', '1300.00', 2),
('Ana Flavia', 'Gerente', '3200.00', 3);
 
 SELECT * FROM colaborador;
 
 INSERT INTO pedidos (data, quantidade, funcionario_id, produto_id) VALUES
 ('20-06-2025', 100, 
 
 