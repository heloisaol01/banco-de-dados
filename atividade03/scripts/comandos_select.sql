-- Comando C1. listar os dados de todas as psicólogas
SELECT * 
FROM PSICOLOGA;

-- Comando C2. listar o id e a data das consultas confirmadas
SELECT id_consulta, dt_hr 
FROM CONSULTA 
WHERE status = 'CONFIRMADA';

-- Comando C3. listar o nome e o e-mail das psicólogas de Natal com pós-graduação
SELECT u.nome, u.email 
FROM USUARIA u 
JOIN PSICOLOGA ps ON ps.cpf = u.cpf
JOIN PERFIL_PROFISSIONAL p ON p.id_perfil_profissional = ps.id_perfil_profissional
WHERE p.tem_pos = TRUE
  AND p.localidade = 'Natal';

-- Comando C4. contar quantas psicólogas há em cada abordagem
SELECT abordagem, COUNT(*) AS total_psicologas 
FROM PERFIL_PROFISSIONAL
WHERE abordagem IS NOT NULL 
GROUP BY abordagem;

-- Comando C5. listar as consultas que tiveram pedido de reagendamento
SELECT id_consulta, dt_hr, status
FROM CONSULTA
WHERE id_consulta IN (
    SELECT id_consulta
    FROM ALTERACAO
    WHERE tipo = 'REAGENDAMENTO'
);