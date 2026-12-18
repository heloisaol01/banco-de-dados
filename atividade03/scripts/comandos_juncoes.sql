-- 1. Listar CRP das psicólogas e suas respectivas abordagens
SELECT p.crp, perfil.abordagem
    FROM psicologa AS p
    INNER JOIN perfil_profissional AS perfil
        ON p.id_usuaria = perfil.id_usuaria;

-- 2. Listar os nomes das pacientes e os seus respectivos objetivos de atendimento
SELECT u.nome, objetivo.nome AS objetivo
    FROM usuaria AS u
    INNER JOIN perfil_paciente AS perfil
        ON u.id_usuaria = perfil.id_usuaria
    INNER JOIN objetivos_atendimento AS objetivo
        ON perfil.id_objetivo_atendimento = objetivo.id_objetivo_atendimento;

-- 3. Listar os nomes das psicólogas e as respectivas quantidades de consultas
SELECT u.nome, COUNT(c.id_consulta) AS qtd_consultas
    FROM usuaria AS u
    INNER JOIN psicologa AS p
        ON u.id_usuaria = p.id_usuaria
    LEFT JOIN consulta AS c
        ON p.id_usuaria = c.id_usuaria_psicologa
    GROUP BY u.id_usuaria, u.nome;

-- 4. Listar nomes das usuárias e os CRPs das psicólogas.
-- Nem toda usuária é psicóloga
SELECT u.nome, p.crp
    FROM usuaria AS u
    FULL OUTER JOIN psicologa AS p
        ON u.id_usuaria = p.id_usuaria;