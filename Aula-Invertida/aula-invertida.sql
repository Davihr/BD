 -- Criando o banco
CREATE DATABASE escola;
USE escola;

-- Criando as tabelas

CREATE TABLE cursos (
    id_curso INT PRIMARY KEY,
    nome_curso VARCHAR(100)
);

CREATE TABLE turmas (
    id_turma INT PRIMARY KEY,
    nome_turma VARCHAR(50),
    id_curso INT,
    FOREIGN KEY (id_curso) REFERENCES cursos(id_curso)
);

CREATE TABLE alunos (
    id_aluno INT PRIMARY KEY,
    nome VARCHAR(100),
    id_turma INT,
    FOREIGN KEY (id_turma) REFERENCES turmas(id_turma)
);

-- Inserindo dados

INSERT INTO cursos VALUES
(1, 'Informática'),
(2, 'Administração'),
(3, 'Mecânica');

INSERT INTO turmas VALUES
(1, 'Turma A', 1),
(2, 'Turma B', 2);

INSERT INTO alunos VALUES
(1, 'Davi', 1),
(2, 'Victor', 1),
(3, 'Gabriel', 2);


-- INNER JOIN

SELECT alunos.nome, turmas.nome_turma
FROM alunos
INNER JOIN turmas
ON alunos.id_turma = turmas.id_turma;


-- LEFT JOIN

SELECT cursos.nome_curso, turmas.nome_turma
FROM cursos
LEFT JOIN turmas
ON cursos.id_curso = turmas.id_curso;


-- RIGHT JOIN

SELECT cursos.nome_curso, turmas.nome_turma
FROM cursos
RIGHT JOIN turmas
ON cursos.id_curso = turmas.id_curso;


-- OUTER JOIN (FULL OUTER JOIN no MySQL)

SELECT cursos.nome_curso, turmas.nome_turma
FROM cursos
LEFT JOIN turmas
ON cursos.id_curso = turmas.id_curso

UNION

SELECT cursos.nome_curso, turmas.nome_turma
FROM cursos
RIGHT JOIN turmas
ON cursos.id_curso = turmas.id_curso;


-- CROSS JOIN

SELECT alunos.nome, cursos.nome_curso
FROM alunos
CROSS JOIN cursos;


-- JOIN com três tabelas

SELECT alunos.nome, turmas.nome_turma, cursos.nome_curso
FROM alunos
JOIN turmas
ON alunos.id_turma = turmas.id_turma
JOIN cursos
ON turmas.id_curso = cursos.id_curso;