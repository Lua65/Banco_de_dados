drop database if exists DB_FITLIFE;
create database DB_FITLIFE;
use DB_FITLIFE;

create table usuarios (
	id_usuario INT PRIMARY KEY,
    nome varchar(45),
    email varchar(45),
    data_nascimento date,
    cidade varchar(45)
);

create table metas (
	id_meta INT PRIMARY KEY,
    id_usuario int,
	tipo_meta varchar(15),
    valor_alvo double,
    data_inicio date,
    status varchar (15),
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
);

create table atividades (
	id_atividade INT PRIMARY KEY,
    id_usuario int,
    tipo_exercicio varchar(15),
    duracao_minutos int,
    calorias_queimadas int,
    data_registro date,
	FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
);
-- INSERTS para a tabela 'usuarios'
--
INSERT INTO usuarios (id_usuario, nome, email, data_nascimento, cidade) VALUES
(1, 'Ana Silva', 'ana.silva@email.com', '1990-05-15', 'Rio de Janeiro'),
(2, 'Bruno Mendes', 'bruno.mendes@email.com', '1985-11-20', 'São Paulo'),
(3, 'Juliana Castro', 'ju.castro@email.com', '1998-03-01', 'Belo Horizonte'),
(4, 'Pedro Almeida', 'pedro.almeida@email.com', '1975-08-25', 'Rio de Janeiro'),
(5, 'Carlos Eduardo', 'carlos.eduardo@email.com', '2000-01-10', 'Porto Alegre'),
(6, 'Fernanda Lima', 'fernanda.lima@email.com', '1992-07-30', 'Curitiba');


--
-- INSERTS para a tabela 'metas'
--
-- O ENUM para 'status' é ('Ativa', 'Concluida')
-- O ENUM para 'tipo_meta' é ('Peso', 'Distancia', 'Calorias')
-- OBS: A meta de id_meta=2 será atualizada para 'Concluida' no passo DML do desafio.
INSERT INTO metas (id_meta, id_usuario, tipo_meta, valor_alvo, data_inicio, status) VALUES
(1, 1, 'Peso', 5.00, '2025-10-01', 'Ativa'),        -- Ana: Perder 5kg
(2, 2, 'Distancia', 50.00, '2025-09-15', 'Ativa'),   -- Bruno: Correr 50km
(3, 3, 'Calorias', 10000.00, '2025-10-20', 'Ativa'), -- Juliana: Queimar 10000 calorias
(4, 4, 'Peso', 10.00, '2025-11-01', 'Ativa'),       -- Pedro: Perder 10kg
(5, 1, 'Distancia', 20.00, '2025-11-15', 'Concluida'); -- Ana: Correr 20km (Já concluída)


--
-- INSERTS para a tabela 'atividades'
--
INSERT INTO atividades (id_atividade, id_usuario, tipo_exercicio, duracao_minutos, calorias_queimadas, data_registro) VALUES
(101, 1, 'Corrida', 45, 450, '2025-11-20'),
(102, 2, 'Ciclismo', 60, 550, '2025-11-21'),
(103, 3, 'Yoga', 30, 150, '2025-11-22'),
(104, 1, 'Caminhada', 30, 200, '2025-11-23'),
(105, 4, 'Musculação', 90, 700, '2025-11-24'),
(106, 3, 'Corrida', 40, 400, '2025-11-25'),
(107, 5, 'Natação', 45, 500, '2025-11-26'),
(108, 6, 'Caminhada', 60, 300, '2025-11-26'),
(109, 4, 'Ciclismo', 75, 650, '2025-11-27'),
(110, 2, 'Corrida', 50, 500, '2025-11-28');

-- 1. Exibir o nome e o e-mail de todos os usuários que têm alguma meta registrada, juntamente com o tipo de meta associado.
select u.nome, u.email, m.tipo_meta from usuarios as u inner join metas as m on u.id_usuario = m.id_usuario;

-- 2. Exibir o nome do usuário e a data de registro de todas as atividades, juntamente com o tipo de exercício realizado.
select u.nome, a.data_registro, a.tipo_exercicio from usuarios as u inner join atividades as a on u.id_usuario = a.id_usuario;

-- 3. Listar o nome do usuário e o valor alvo de todas as metas que têm o status de 'Ativa'.
select u.nome, m.valor_alvo from usuarios as u inner join metas as m on u.id_usuario = m.id_usuario where m.status = 'Ativa';

-- 4. Exibir o tipo de exercício e a duração em minutos para todas as atividades que foram registradas pelo usuário de nome 'Ana Silva'.
select a.tipo_exercicio, a.duracao_minutos, u.nome from atividades as a inner join usuarios as u on u.id_usuario = a.id_usuario where u.nome = 'Ana Silva';

-- 5. Listar o nome de todos os usuários que têm metas do tipo 'Peso', exibindo também o id_meta correspondente.
select u.nome, m.tipo_meta, m.id_meta from usuarios as u inner join metas as m on u.id_usuario = m.id_usuario where m.tipo_meta = 'Peso';

-- 6. Exibir o nome do usuário e a quantidade de calorias queimadas em todas as atividades de 'Caminhada'.
select u.nome, a.calorias_queimadas, a.tipo_exercicio from usuarios as u inner join atividades as a on u.id_usuario = a.id_usuario where a.tipo_exercicio = 'caminhada';

-- 7. Listar o nome do usuário e o tipo de meta para todas as metas que foram concluídas (status = 'Concluida').
select u.nome, m.tipo_meta, m.status from usuarios as u inner join metas as m on u.id_usuario = m.id_usuario where m.status = 'Concluida';

-- 8. Exibir o nome e a cidade do usuário que registrou a atividade com o id_atividade igual a 105.
select u.nome, u.cidade, a.id_atividade from usuarios as u inner join atividades as a on u.id_usuario = a.id_usuario where a.id_atividade = 105;

-- 9. Listar o nome do usuário e a média de calorias queimadas por ele, mas apenas para os usuários que têm metas ativas.
SELECT u.nome, AVG(a.calorias_queimadas) AS media_calorias
FROM usuarios AS u
INNER JOIN atividades AS a ON u.id_usuario = a.id_usuario
INNER JOIN metas AS m ON u.id_usuario = m.id_usuario
WHERE m.status = 'Ativa' GROUP BY u.id_usuario, u.nome;

-- 10. Exibir o nome do usuário e a soma total da duração em minutos de suas atividades. O resultado deve incluir somente usuários que têm registrado atividades e metas de 'Distancia'.
SELECT u.nome, SUM(a.duracao_minutos) AS total_minutos FROM usuarios AS u 
INNER JOIN atividades AS a ON u.id_usuario = a.id_usuario
INNER JOIN metas AS m ON u.id_usuario = m.id_usuario
WHERE m.tipo_meta = 'Distancia' GROUP BY u.id_usuario, u.nome;