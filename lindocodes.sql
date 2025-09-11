CREATE DATABASE escola;
USE escola;

CREATE TABLE professor (
    id_professor INT AUTO_INCREMENT PRIMARY KEY, 
    nome VARCHAR(100) NOT NULL,                 
    especialidade VARCHAR(100),                
    salario DECIMAL(10,2),                    
    uf CHAR(2)                                   
);

CREATE TABLE disciplina (
    id_disciplina INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    id_professor INT,                           professor
    carga_horaria INT,
    FOREIGN KEY (id_professor) REFERENCES professor(id_professor)
);

CREATE TABLE aluno (
    id_aluno INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    sexo CHAR(1),
    data_nascimento DATE,
    nota_final DECIMAL(4,2),
    ativo BOOLEAN
);

CREATE TABLE curso (
    id_curso INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    carga_horaria INT,
    modalidade VARCHAR(50)
);

CREATE TABLE matricula (
    id_matricula INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno INT,
    id_curso INT,
    data_matricula DATE,
    FOREIGN KEY (id_aluno) REFERENCES aluno(id_aluno),
    FOREIGN KEY (id_curso) REFERENCES curso(id_curso)
);

CREATE TABLE login (
    id_login INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno INT,
    data_hora DATETIME,
    ip VARCHAR(45),
    sucesso BOOLEAN,
    FOREIGN KEY (id_aluno) REFERENCES aluno(id_aluno)
);

-- Professores
INSERT INTO professor (nome, especialidade, salario, uf) VALUES
('Maria Silva', 'Matemática', 3800.00, 'DF'),
('Vinicius', 'Ingles', 2700.00, 'BA'),
('Victor bola 8', 'Sociologia', 2400.00, 'SC'),
('Alexandre', 'Informatica', 5000.00, 'AM'),
('Polacat', 'Portugues', 6200.00, 'PB'),
('Guilherme Marinho', 'Fisica quantica', 3000.00, 'MT'),
('Neymar', 'Educação fisica', 2500.00, 'RS'),
('Joelinton', 'Quimica', 3000.00, 'RN'),
('Geromel', 'Projeto de vida', 2300.00, 'CE'),
('João Souza', 'História', 3700.00, 'RJ');
SELECT * FROM professor;

-- Disciplinas
INSERT INTO disciplina (nome, id_professor, carga_horaria) VALUES
('Matematica', 6, 60),
('Ingles', 7, 50),
('Sociologia', 8, 30),
('Informatica', 9, 60),
('Portugues', 10, 60),
('Fisica Quantica', 11, 30),
('Educação Fisica', 12, 40),
('Quimica', 13, 40),
('Projeto de Vida', 14, 20),
('Historia', 15, 70);
SELECT * FROM disciplina;

-- Alunos
INSERT INTO aluno (nome, sexo, data_nascimento, nota_final, ativo) VALUES
('Piquerez', 'M', '2002-04-14', 9.5, TRUE),
('Khellven', 'M', '2004-11-18', 7.3, TRUE),
('Murilo', 'M', '2000-01-03', 8.0, TRUE),
('Gomez', 'M', '1995-03-08', 7.5, TRUE),
('Andreas Pereira', 'M', '1999-01-25', 8.1, TRUE),
('Anibal Moreno', 'M', '2001-04-21', 9.3, TRUE),
('Mauricio', 'M', '2005-10-20', 10, TRUE),
('Facundo Torres', 'M', '2006-09-18', 9.0, TRUE),
('Vitor Roque', 'M', '2006-05-06', 8.5, TRUE),
('Felipe Anderson', 'M', '1998-08-29', 9.2, TRUE);
SELECT * FROM aluno;

-- Cursos
INSERT INTO curso (nome, carga_horaria, modalidade) VALUES
('Algebra', 4000, 'Presencial'),
('Ingles', 3600, 'EAD'),
('Sociologia Juridica', 1000, 'Presencial'),
('Front-End', 2500, 'EAD'),
('Portugûes', 5000, 'Presencial'),
('Física Quantica', 3600, 'Presencial'),
('Natação', 3000, 'Presencial'),
('Quimica organica', 2600, 'Presencial'),
('Projeto de vida', 1600, 'EAD'),
('História do Brasil', 4000, 'EAD');
SELECT * FROM curso;

-- Matrículas
INSERT INTO matricula (id_aluno, id_curso, data_matricula) VALUES
(15, 6, '2025-03-05'),
(16, 7, '2025-02-10'),
(17, 8, '2025-01-07'),
(18, 9, '2025-03-03'),
(19, 10, '2025-02-10'),
(20, 11, '2025-01-15'),
(21, 12, '2025-03-13'),
(22, 13, '2025-02-19'),
(23, 14, '2025-01-20'),
(24, 15, '2025-02-03');

-- Logins
INSERT INTO login (id_aluno, data_hora, ip, sucesso) VALUES
(1, '2024-05-01 08:30:00', '192.168.1.10', TRUE),
(2, '2024-05-01 09:15:00', '192.168.1.11', FALSE);
