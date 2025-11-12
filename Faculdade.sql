create database dados;
use dados;
show tables;
SELECT * FROM Curso;
SELECT * FROM Aluno;
SELECT * FROM Matricula;

create table Aluno (
ra Int Not Null Primary Key,
nome_aluno varchar(100),
nascimento date
);

Insert into Aluno (ra, nome_aluno, nascimento) Values
( 123456, 'Ana', '1972-01-10'),
( 123457, 'Bianca', '1973-02-11'),
( 123458, 'Carla', '1987-12-12'),
( 123459, 'Danilo', '1990-10-02'),
( 123460, 'Eliana', '1987-01-01');

create table Curso (
codigo Int Not Null Primary Key auto_increment,
nome_curso varchar(100),
ch_curso varchar(3),
inicio date,
termino date
);

Insert into Curso (nome_curso, ch_curso, inicio, termino) Values
('java', '360', '2007-12-01', '2008-10-10'),
('auto cad', '60', '2008-01-10', '2008-05-10'),
('php', '90', '2008-02-15', '2008-07-10'),
('redes', '60', '2008-01-20', '2008-03-20');

create table Matricula (
ra Int NOT NULL,
curso Int Not Null,
data_matricula date,
valor decimal(6,2),
PRIMARY KEY (ra, curso),
FOREIGN KEY (ra) REFERENCES Aluno(ra)
);

Insert into Matricula (curso, ra, data_matricula, valor) Values
(1, 123456, '2007-09-10', 100.00),
(3, 123456, '2007-10-01', 60.00),
(1, 123457, '2007-09-01', 100.00),
(2, 123458, '2008-01-11', 50.00),
(2, 123459, '2007-07-20', 50.00),
(1, 123460, '2007-08-10', 80.00);


-- Listar RA, nome do aluno e nome do curso  em que o  aluno está matriculado.
select ra, nome_aluno as Aluno from Aluno, nome_curso as Curso from Aluno inner join Matricula on ra inner join Curso on 

SELECT 
    a.ra,
    a.nome_aluno AS Aluno,
    c.nome_curso AS Curso
FROM 
    Aluno a
INNER JOIN 
    Matricula m ON a.ra = m.ra
INNER JOIN 
    Curso c ON m.curso = c.codigo;

-- Listar RA, nome do aluno e nome do curso  em que o aluno está matriculado, ordenado por nome do curso. 

-- Exibir o  nome de cada curso que  teve matriculas e quantos alunos tem matriculados em cada um deles  (Obs. Usar apelido para o campo do número de alunos).

-- Exibir o  nome de todos os cursos e  quantos alunos tem matriculados em cada um (Obs. Caso algum curso não tenha matrículas, exibir número de alunos =0).

-- Exibir o  nome do curso e o  valor total recebido das matrículas  em cada um deles

-- Exibir o  nome do curso, o  valor total recebido das matrículas  em cada um deles e o  total arrecadado em matrículas pela escola.

-- Exibir o  valor médio pago  em matrícula na escola.  Chamar a coluna que exibirá a  média  de valor médio e seu conteúdo deve ser exibido com  2 casas decimais 

-- Exibir o  nome  e o valor médio de  matrícula de cada curso.  Chamar a coluna que exibirá a média de  valor médio  e seu conteúdo exibido com  2 casas decimais 

-- Exibir  nome dos cursos  que não são VIP ( ou seja  que tenha pelo menos 2 alunos) e a quantidade de alunos matriculados em cada um deles.

-- Exiba o  nome dos cursos com mesma carga horária do curso de auto cad.

-- Exiba  nome de todos os alunos que  fazem aniversário no mesmo mês que Ana.

-- Exiba  todos os cursos com início em janeiro de 2008  que tenham alunos matriculados.

-- Exiba  todos os cursos com início em janeiro de 2008 independente de ter alunos matriculados ou não. 

-- Exiba o  nome do aluno e do curso de todos os  alunos que fizeram matrícula antes da data de início do curso no qual se matriculou, pois esses vão ganhar um brinde. Observe que a Carla se matriculou no curso de auto cad após o inicio do curso, portanto ela não foi listada e não receberá brinde.

-- Listar os cursos que ainda não iniciaram 

-- Listar os  alunos que fizeram matrícula de Sábado pois eles também receberão brindes

-- Os alunos que  fizeram matrícula de Sábado receberão 50%  do valor pago na matrícula de volta, para incentivar essa prática de ir se matricular em cursos sempre aos sábados pois é o dia que a escola tem um plantão de matrícula.  Exibir o nome do aluno e o valor a restituir (apelidar a coluna com esse nome, e exibir o valor com 2 casas decimais) 

-- Exibir o nome e a idade dos alunos 

-- Listar o  nome dos cursos e a duração em meses de cada um, sabendo o seguinte:
-- PERIOD_DIFF - Retorna a diferença, em meses, entre dois períodos informados. O período deve estar no formato AAAAMM ou AAMM
-- Sintaxe: PERIOD_DIFF(periodo1, periodo2)
-- Exemplo 01: Diferença entre o ano de 2010, mês 02 e o ano 2009, mês 07 mysql> SELECT PERIOD_DIFF(201002, 200907); resposta: 7


