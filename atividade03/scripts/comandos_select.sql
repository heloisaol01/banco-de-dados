-- C1. listar os dados de todas as psicólogas
SELECT * 
FROM PSICOLOGA;

-- C2. listar o id e a data das consultas confirmadas
SELECT id_consulta, dt_hr 
FROM CONSULTA 
WHERE status = 'CONFIRMADA';

-- C3. listar o nome e o e-mail das psicólogas de Natal com pós-graduação
SELECT u.nome, u.email 
FROM USUARIA u 
JOIN PSICOLOGA ps ON ps.id_usuaria = u.id_usuaria
JOIN PERFIL_PROFISSIONAL p ON p.id_usuaria = u.id_usuaria
WHERE p.tem_pos = TRUE
  AND p.cidade = 'Natal';

-- C4. contar quantas psicólogas há em cada abordagem
SELECT p.abordagem, COUNT(*) AS total_psicologas
FROM PSICOLOGA ps
JOIN PERFIL_PROFISSIONAL p ON p.id_usuaria = ps.id_usuaria
GROUP BY p.abordagem;

-- C5. listar as consultas que tiveram pedido de reagendamento
SELECT id_consulta, dt_hr, status
FROM CONSULTA
WHERE id_consulta IN (
    SELECT id_consulta
    FROM ALTERACAO
    WHERE tipo = 'REAGENDAMENTO'
);