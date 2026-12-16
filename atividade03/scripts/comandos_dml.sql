-- B1. inserir 5 registros em cada uma das 13 tabelas do modelo relacional

-- 1. pre_usuaria (5 registros: ids 1 a 5)
INSERT INTO pre_usuaria (status_solicitacao, justificativa, dt_cadastro) VALUES
    ('APROVADA', 'Documentação completa e validada.', '2026-10-01 09:00:00'),
    ('APROVADA', 'Cadastro regularizado.', '2026-10-02 10:15:00'),
    ('APROVADA', 'Atende aos critérios do projeto.', '2026-10-03 14:20:00'),
    ('APROVADA', 'Solicitação deferida pela equipe.', '2026-10-04 16:40:00'),
    ('PENDENTE', 'Aguardando validação inicial.', '2026-10-05 11:10:00');

-- 2. usuaria (5 registros: ids 1 a 5, referenciando pre_usuaria 1 a 5)
INSERT INTO usuaria (cpf, foto_perfil, nome, email, senha, id_pre_usuaria) VALUES
    ('11111111111', 'https://exemplo.com/fotos/ana.jpg', 'Ana Paula Silva', 'ana.silva@email.com', 'hash_senha_1', 1),
    ('22222222222', NULL, 'Beatriz Costa', 'beatriz.costa@email.com', 'hash_senha_2', 2),
    ('33333333333', 'https://exemplo.com/fotos/carla.jpg', 'Carla Mendes', 'carla.mendes@email.com', 'hash_senha_3', 3),
    ('44444444444', 'https://exemplo.com/fotos/diana.jpg', 'Diana Rocha', 'diana.rocha@email.com', 'hash_senha_4', 4),
    ('55555555555', NULL, 'Elisa Ferreira', 'elisa.ferreira@email.com', 'hash_senha_5', 5);

-- 3. psicologa (5 registros: ids 1, 2, 3, 4, 5)
INSERT INTO psicologa (id_usuaria, crp, telefone) VALUES
    (1, 'CRP-06/10001', '11999990001'),
    (2, 'CRP-06/10002', '11999990002'),
    (3, 'CRP-06/10003', '11999990003'),
    (4, 'CRP-06/10004', '11999990004'),
    (5, 'CRP-06/10005', '11999990005');

-- 4. paciente (5 registros: ids 1, 2, 3, 4, 5)
INSERT INTO paciente (id_usuaria, dt_nasc) VALUES
    (1, '1995-04-12'),
    (2, '1998-08-25'),
    (3, '1992-11-03'),
    (4, '2000-01-19'),
    (5, '1990-06-30');

-- 5. perfil_profissional (5 registros: ids 1, 2, 3, 4, 5)
INSERT INTO perfil_profissional (id_usuaria, uf, cidade, inst_formacao, abordagem, comprovante_pos, tem_pos, motivacao) VALUES
    (1, 'SP', 'São Paulo', 'USP', 'TCC', 'https://exemplo.com/docs/pos1.pdf', TRUE, 'Apoiar mulheres em situação de vulnerabilidade.'),
    (2, 'SP', 'Campinas', 'UNICAMP', 'Psicanálise', 'https://exemplo.com/docs/pos2.pdf', TRUE, 'Contribuir com escuta clínica voluntária.'),
    (3, 'RJ', 'Rio de Janeiro', 'UFRJ', 'Humanista', 'https://exemplo.com/docs/pos3.pdf', FALSE, 'Oferecer acolhimento psicológico acessível.'),
    (4, 'MG', 'Belo Horizonte', 'UFMG', 'Sistêmica', 'https://exemplo.com/docs/pos4.pdf', TRUE, 'Atuar no cuidado emocional de pacientes.'),
    (5, 'RN', 'Natal', 'UFRN', 'TCC', 'https://exemplo.com/docs/pos5.pdf', FALSE, 'Fortalecer a rede de apoio comunitário.');

-- 6. canal_seguro (5 registros: ids 1 a 5)
INSERT INTO canal_seguro (nome) VALUES
    ('WhatsApp'),
    ('Ligação telefônica'),
    ('E-mail'),
    ('Telegram'),
    ('SMS');

-- 7. objetivos_atendimento (5 registros: ids 1 a 5)
INSERT INTO objetivos_atendimento (nome) VALUES
    ('Controle de ansiedade'),
    ('Elaboração de luto'),
    ('Fortalecimento da autoestima'),
    ('Conflitos familiares'),
    ('Prevenção ao esgotamento emocional');

-- 8. sentimentos_recentes (5 registros: ids 1 a 5)
INSERT INTO sentimentos_recentes (nome) VALUES
    ('Ansiedade'),
    ('Tristeza'),
    ('Sobrecarga'),
    ('Insegurança'),
    ('Esperança');

-- 9. perfil_paciente (5 registros: ids 1, 2, 3, 4, 5)
INSERT INTO perfil_paciente (id_usuaria, pd_receber_msg, risco_imediato, seguranca_casa, id_canal_seguro, id_objetivo_atendimento, id_sentimentos_recentes) VALUES
    (1, TRUE, FALSE, TRUE, 1, 1, 1),
    (2, TRUE, FALSE, TRUE, 2, 2, 2),
    (3, FALSE, TRUE, FALSE, 3, 3, 3),
    (4, TRUE, FALSE, TRUE, 4, 4, 4),
    (5, TRUE, FALSE, TRUE, 5, 5, 5);

-- 10. disponibilidade (5 registros: ids 1 a 5)
INSERT INTO disponibilidade (dt_hr, id_usuaria) VALUES
    ('2026-12-10 09:00:00', 1),
    ('2026-12-11 14:00:00', 2),
    ('2026-12-12 10:30:00', 3),
    ('2026-12-14 16:00:00', 4),
    ('2026-12-15 11:00:00', 5);

-- 11. consulta (5 registros: ids 1 a 5)
INSERT INTO consulta (status, dt_hr, id_usuaria_paciente, id_usuaria_psicologa) VALUES
    ('REALIZADA', '2026-11-05 10:00:00', 2, 1),
    ('REALIZADA', '2026-11-06 14:00:00', 3, 2),
    ('CONFIRMADA', '2026-12-18 09:00:00', 4, 3),
    ('REAGENDADA', '2026-12-20 15:00:00', 5, 4),
    ('CANCELADA', '2026-11-10 11:00:00', 1, 5);

-- 12. feedback (5 registros: ids 1 a 5, cada um vinculado a uma consulta única 1 a 5)
INSERT INTO feedback (nota, descricao, id_consulta) VALUES
    (5, 'Atendimento muito acolhedor e esclarecedor.', 1),
    (4, 'Ótima escuta e condução da sessão.', 2),
    (5, 'Excelente acolhimento inicial.', 3),
    (4, 'Comunicação clara e empática.', 4),
    (3, 'Atendimento adequado, porém houve imprevisto no horário.', 5);

-- 13. alteracao (5 registros: ids 1 a 5)
INSERT INTO alteracao (tipo, descricao, documento, status, id_consulta) VALUES
    ('REAGENDAMENTO', 'Necessidade de ajuste de horário por compromisso médico.', 'https://exemplo.com/docs/alt1.pdf', 'APROVADA', 1),
    ('CANCELAMENTO', 'Imprevisto familiar no dia agendado.', 'https://exemplo.com/docs/alt2.pdf', 'APROVADA', 2),
    ('REAGENDAMENTO', 'Solicitação de novo horário pela paciente.', 'https://exemplo.com/docs/alt3.pdf', 'PENDENTE', 3),
    ('REAGENDAMENTO', 'Readequação de agenda da profissional.', 'https://exemplo.com/docs/alt4.pdf', 'APROVADA', 4),
    ('CANCELAMENTO', 'Cancelamento solicitado com antecedência.', 'https://exemplo.com/docs/alt5.pdf', 'APROVADA', 5);



-- B2. UPDATE em um campo de TODOS os registros de uma tabela
UPDATE perfil_paciente
SET pd_receber_msg = TRUE;


-- B3. UPDATE em um campo com CONDIÇÃO SIMPLES
UPDATE consulta
SET status = 'REALIZADA'
WHERE status = 'CONFIRMADA';

-- B4. UPDATE em um campo com CONDIÇÃO COMPOSTA
UPDATE pre_usuaria
SET status_solicitacao = 'APROVADA'
WHERE status_solicitacao = 'PENDENTE'
  AND dt_cadastro < '2026-12-01 00:00:00';


-- B5. UPDATE em DOIS campos com CONDIÇÃO
UPDATE perfil_profissional
SET cidade = 'São Paulo',
    tem_pos = TRUE
WHERE id_usuaria = 3;

-- B6. UPDATE usando o ANTIGO VALOR do próprio campo
UPDATE usuaria
SET nome = nome || ' (Verificada)'
WHERE id_usuaria = 1;


-- B7. UPDATE usando uma FUNÇÃO
UPDATE usuaria
SET email = LOWER(TRIM(email))
WHERE id_usuaria <= 5;

-- B8. DELETE para remover TODOS os registros de uma tabela
DELETE FROM alteracao;

-- B9. DELETE com CONDIÇÃO SIMPLES
DELETE FROM feedback
WHERE nota < 4;

-- B10. DELETE com CONDIÇÃO COMPOSTA
DELETE FROM consulta
WHERE status = 'CANCELADA'
  AND id_consulta = 5;


-- B11. DELETE utilizando uma FUNÇÃO na condição
DELETE FROM disponibilidade
WHERE EXTRACT(YEAR FROM dt_hr) = 2026
  AND id_disponibilidade = 5;