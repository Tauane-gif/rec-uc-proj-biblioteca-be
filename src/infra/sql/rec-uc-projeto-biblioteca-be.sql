--- CREATE ALUNO --- 

CREATE SEQUENCE seq_ra START 1;

CREATE TABLE Aluno (
    id_aluno INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ra VARCHAR (7) UNIQUE NOT NULL,
    nome VARCHAR (80) NOT NULL,
    sobrenome VARCHAR (80) NOT NULL,
    data_nascimento DATE,
    endereco VARCHAR (200),
    email VARCHAR (80),
    celular VARCHAR (20) NOT NULL
);

SELECT * FROM Aluno 

--- CRIANDO RA ---

CREATE OR REPLACE FUNCTION gerar_ra() RETURNS TRIGGER AS $$
BEGIN
    NEW.ra := 'AAA' || TO_CHAR(nextval('seq_ra'), 'FM0000');
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_gerar_ra
BEFORE INSERT ON Aluno
FOR EACH ROW EXECUTE FUNCTION gerar_ra();

--- CREATE LIVRO ---
DROP TABLE Livro

CREATE TABLE Livro (
    id_livro INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    titulo VARCHAR (200) NOT NULL,
    autor VARCHAR (150) NOT NULL,
    editora VARCHAR (100) NOT NULL,
    ano_publicacao VARCHAR (5),
    isbn VARCHAR (20),
    quant_total INTEGER NOT NULL,
    quant_disponivel INTEGER NOT NULL,
    valor_aquisicao DECIMAL (10,2),
    status_livro_emprestado VARCHAR (20)
);

SELECT * FROM Livro 

--- INSERTS ALUNO --

INSERT INTO Aluno (nome, sobrenome, data_nascimento, endereco, email, celular) 
VALUES 
('Carol', 'McGregor', '2003-02-15', 'Rua ULC, 126', 'mcgregor@ulc.com', '16998959234'),
('Ayla', 'Nunes', '2002-09-26', 'Rua UCC, 456', 'ayla.nunes@ucc.com', '16998792305'),
('Lucas', 'Ferreira', '2005-03-22', 'Rua das Flores, 123', 'lucasf@gmail.com', '16991234567'),
('Mariana', 'Souza', '2006-07-15', 'Av. Brasil, 890', 'marisouza@email.com', '16992345678'),
('Pedro', 'Almeida', '2004-11-02', 'Rua Central, 45', 'pedroa@outlook.com', '16993456789'),
('Ana', 'Oliveira', '2007-01-30', 'Rua das Palmeiras, 678', 'anaoliveira@email.com', '16994567890'),
('Rafael', 'Costa', '2005-06-18', 'Av. Paulista, 1500', 'rafaelc@gmail.com', '16995678901'),
('Juliana', 'Mendes', '2008-09-25', 'Rua do Sol, 321', 'julimendes@email.com', '16996789012'),
('Bruno', 'Ribeiro', '2006-12-05', 'Rua da Paz, 222', 'brunor@email.com', '16997890123'),
('Camila', 'Barbosa', '2004-08-14', 'Av. Independência, 555', 'camibarbosa@email.com', '16998901234'),
('Felipe', 'Gomes', '2009-04-10', 'Rua Verde, 87', 'felipeg@email.com', '16999012345'),
('Patrícia', 'Martins', '2007-10-28', 'Rua Azul, 741', 'patriciam@email.com', '16990123456'),
('Diego', 'Nunes', '2005-02-19', 'Av. das Nações, 369', 'diegon@email.com', '16991239876'),
('Larissa', 'Teixeira', '2008-06-07', 'Rua Primavera, 852', 'larissat@email.com', '16992348765'),
('Gustavo', 'Rocha', '2004-09-12', 'Rua Horizonte, 963', 'gustavor@email.com', '16993457654'),
('Beatriz', 'Correia', '2006-05-03', 'Av. Atlântica, 111', 'bia.correia@email.com', '16994566543'),
('Eduardo', 'Pereira', '2009-11-21', 'Rua do Comércio, 404', 'eduardop@email.com', '16995675432'),
('Fernanda', 'Dias', '2007-03-17', 'Rua Esperança, 258', 'fernandad@email.com', '16996784321'),
('Thiago', 'Cardoso', '2005-07-29', 'Av. Liberdade, 777', 'thiagoc@email.com', '16997893210'),
('Renata', 'Lopes', '2008-12-01', 'Rua das Acácias, 135', 'renalopes@email.com', '16998902198');

SELECT * FROM Aluno;
--- LIVRO ---

INSERT INTO Livro (titulo, autor, editora, ano_publicacao, isbn, quant_total, quant_disponivel, valor_aquisicao, status_livro_emprestado) 
VALUES 
('A Floresta dos Segredos', 'Carla Mendes', 'Editora Horizonte', '2010', '978-1234567890', 10, 8, 65.00, 'Disponível'),
('Mistério na Escola', 'João Pereira', 'Editora Saber', '2015', '978-1234567891', 12, 10, 50.00, 'Disponível'),
('Viagem ao Espaço Azul', 'Marina Costa', 'Editora Futuro', '2018', '978-1234567892', 8, 6, 70.00, 'Disponível'),
('O Segredo do Lago', 'Fernanda Alves', 'Editora Luz', '2012', '978-1234567893', 9, 7, 55.00, 'Disponível'),
('Aventura na Montanha', 'Ricardo Nunes', 'Editora Trilhas', '2016', '978-1234567894', 7, 5, 60.00, 'Disponível'),
('Harry Potter e o Prisioneiro de Azkaban', 'J.K. Rowling', 'Rocco', '1999', '9788532512062', 15, 10, 80.00, 'Disponível'),
('O Pequeno Príncipe', 'Antoine de Saint-Exupéry', 'Agir', '1943', '9788522008731', 12, 12, 50.00, 'Disponível'),
('É Assim que Acaba', 'Colleen Hoover', 'Galera Record', '2016', '9788501112519', 10, 7, 60.00, 'Disponível'),
('A Hipótese do Amor', 'Ali Hazelwood', 'Arqueiro', '2021', '9786555653307', 9, 6, 75.00, 'Disponível'),
('A Seleção', 'Kiera Cass', 'Seguinte', '2012', '9788565765015', 8, 5, 55.00, 'Disponível'),
('Histórias de um Jovem Herói', 'Paulo Martins', 'Editora Saber', '2014', '978-1234567895', 11, 9, 80.00, 'Disponível'),
('O Diário Perdido', 'Juliana Rocha', 'Editora Horizonte', '2011', '978-1234567896', 6, 4, 45.00, 'Disponível'),
('A Cidade Escondida', 'Lucas Teixeira', 'Editora Mistério', '2019', '978-1234567897', 10, 7, 75.00, 'Disponível'),
('O Enigma da Biblioteca', 'Patrícia Gomes', 'Editora Conhecimento', '2013', '978-1234567898', 13, 11, 40.00, 'Disponível'),
('Contos da Noite', 'Bruno Carvalho', 'Editora Lua', '2009', '978-1234567899', 5, 3, 35.00, 'Disponível'),
('A Ilha Misteriosa do Sul', 'Gabriel Ferreira', 'Editora Aventura', '2017', '978-1234567800', 9, 6, 90.00, 'Disponível'),
('Segredos do Passado', 'Larissa Dias', 'Editora Tempo', '2020', '978-1234567801', 14, 12, 85.00, 'Disponível'),
('O Guardião da Chave', 'Eduardo Ribeiro', 'Editora Fantasia', '2015', '978-1234567802', 8, 5, 60.00, 'Disponível'),
('A Escola Encantada', 'Camila Barbosa', 'Editora Jovem', '2018', '978-1234567803', 10, 9, 55.00, 'Disponível'),
('O Mistério do Relógio', 'Felipe Correia', 'Editora Suspense', '2012', '978-1234567804', 7, 4, 65.00, 'Disponível');

SELECT * FROM Livro;

--- CREATE EMPRESTIMO ---
DROP TABLE Empestimo
CREATE TABLE Emprestimo (
    id_emprestimo INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_aluno INT REFERENCES Aluno(id_aluno),
    id_livro INT REFERENCES Livro(id_livro),
    data_emprestimo DATE NOT NULL,
    data_devolucao DATE,
    status_emprestimo VARCHAR (20)
);

SELECT * FROM Emprestimo;

--- INSERT EMPRESTIMO ---

INSERT INTO Emprestimo (id_aluno, id_livro, data_emprestimo, data_devolucao, status_emprestimo) 
VALUES
(1, 2, '2024-09-01', '2024-09-15', 'Em andamento'),
(2, 1, '2024-09-02', '2024-09-16', 'Em andamento'),
(3, 5, '2024-09-03', '2024-09-17', 'Em andamento'),
(5, 3, '2024-09-04', '2024-09-18', 'Em andamento'),
(4, 6, '2024-09-05', '2024-09-19', 'Em andamento'),
(6, 4, '2024-09-06', '2024-09-20', 'Em andamento'),
(7, 8, '2024-09-07', '2024-09-21', 'Em andamento'),
(8, 7, '2024-09-08', '2024-09-22', 'Em andamento'),
(10, 9, '2024-09-09', '2024-09-23', 'Em andamento'),
(9, 10, '2024-09-10', '2024-09-24', 'Em andamento'),
(1, 10, '2024-09-11', '2024-09-25', 'Em andamento'),
(2, 3, '2024-09-11', '2024-09-25', 'Em andamento'),
(4, 5, '2024-09-11', '2024-09-25', 'Em andamento'),
(6, 2, '2024-09-11', '2024-09-25', 'Em andamento'),
(11, 12, '2024-12-03', '2025-01-03', 'Em andamento'),
(12, 11, '2024-09-04', '2024-10-04', 'Em andamento'),
(13, 15, '2024-03-05', '2024-04-05', 'Em andamento'),
(15, 13, '2024-11-10', '2024-12-10', 'Em andamento'),
(14, 20, '2024-07-05', '2024-07-10', 'Em andamento'),
(16, 14, '2024-09-06', '2024-10-20', 'Em andamento'),
(17, 18, '2024-12-07', '2025-01-21', 'Em andamento'),
(18, 17, '2024-12-08', '2024-12-22', 'Em andamento'),
(20, 19, '2025-03-09', '2025-04-09', 'Em andamento'),
(19, 10, '2025-01-10', '2024-02-10', 'Em andamento');

SELECT *FROM Emprestimo; 

SELECT 
    a.ra, 
    a.nome, 
    a.sobrenome, 
    a.celular, 
    l.titulo, 
    l.autor, 
    l.editora, 
    e.data_emprestimo, 
    e.data_devolucao, 
    e.status_emprestimo
FROM 
    Emprestimo e
JOIN 
    Aluno a ON e.id_aluno = a.id_aluno
JOIN 
    Livro l ON e.id_livro = l.id_livro;