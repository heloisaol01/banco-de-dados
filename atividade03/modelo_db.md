# Atividade 03 - Modelagem Relacional e SQL

## 1. Identificação da Equipe
* **Projeto:** Construção dos Comandos SQL para a aplicação existente Marias
* **Integrante 1:** Heloísa Lacerda
* **Integrante 2:** Kátia Virgínia
* **Integrante 3:** Louise Chacon

---

## 2. Diagrama Relacional
![Diagrama Relacional](img/marias-DR.png)

---

## 3. Dicionário de Dados

---
**Tabela** : PRE_USUARIA

*Descrição* : Armazena os dados da usuária antes de ser aceita como psicóloga voluntária ou paciente

*Observações* :

*Restrições de integridade* :

- `PK_PRE_USUARIA`: a chave primária é id_pre_usuaria.

| Colunas | Descrição | Tipo de Dado | Tamanho | Null | PK | FK | Unique | Identity | Default | Check |
| ------- | --------- | ------------ | ------- | ---- | -- | -- | ------ | -------- | ------- | ----- |
| id_pre_usuaria | identificação como pre_usuaria | INTEGER |  | &#9744; | &#9745; | &#9744; | &#9744; | &#9745; |  |  |
| status_solicitacao | status da solicitação para restrição de acesso | VARCHAR | 50 | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |
| justificativa | justificativa de recusa se for o caso | TEXT |  | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |
| dt_cadastro | data de cadastro | TIMESTAMP |  | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |

---
**Tabela** : USUARIA

*Descrição* : Armazena os dados da usuária

*Observações* :

*Restrições de integridade* :

- `PK_USUARIA`: a chave primária é id_usuaria.
- `UQ_USUARIA_CPF`: único para cada usuária.
- `UQ_USUARIA_EMAIL`: único para cada usuária.
- `FK_USUARIA_PRE_USUARIA`: id_pre_usuaria referencia o id_pre_usuaria de PRE_USUARIA.
- `UQ_USUARIA_PRE_USUARIA`: cada solicitação origina uma única usuária.

| Colunas | Descrição | Tipo de Dado | Tamanho | Null | PK | FK | Unique | Identity | Default | Check |
| ------- | --------- | ------------ | ------- | ---- | -- | -- | ------ | -------- | ------- | ----- |
| id_usuaria | identificação da usuária | INTEGER |  | &#9744; | &#9745; | &#9744; | &#9744; | &#9745; |  |  |
| cpf | cpf para identificação | CHAR | 11 | &#9744; | &#9744; | &#9744; | &#9745; | &#9744; |  |  |
| foto_perfil | URL da foto de perfil | VARCHAR | 255 | &#9745; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |
| nome | nome da usuária | VARCHAR | 150 | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |
| email | email da usuária | VARCHAR | 100 | &#9744; | &#9744; | &#9744; | &#9745; | &#9744; |  |  |
| senha | senha de acesso | VARCHAR | 100 | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |
| id_pre_usuaria | solicitação que originou a usuária | INTEGER |  | &#9744; | &#9744; | &#9745; | &#9745; | &#9744; |  |  |

---
**Tabela** : PSICOLOGA

*Descrição* : Armazena a identificação e o contato das psicólogas

*Observações* :

*Restrições de integridade* :

- `PK_PSICOLOGA`: a chave primária é id_usuaria.
- `FK_PSICOLOGA_USUARIA`: id_usuaria referencia id_usuaria de USUARIA.
- `UQ_PSICOLOGA_CRP`: o CRP é único para cada psicóloga.

| Colunas | Descrição | Tipo de Dado | Tamanho | Null | PK | FK | Unique | Identity | Default | Check |
| ------- | --------- | ------------ | ------- | ---- | -- | -- | ------ | -------- | ------- | ----- |
| id_usuaria | identificação da psicóloga | INTEGER |  | &#9744; | &#9745; | &#9745; | &#9744; | &#9744; |  |  |
| crp | registro no Conselho Regional de Psicologia | VARCHAR | 15 | &#9744; | &#9744; | &#9744; | &#9745; | &#9744; |  |  |
| telefone | contato profissional | VARCHAR | 15 | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |

---
**Tabela** : PACIENTE

*Descrição* : Armazena a identificação das pacientes

*Observações* :

*Restrições de integridade* :

- `PK_PACIENTE`: a chave primária é id_usuaria.
- `FK_PACIENTE_USUARIA`: id_usuaria referencia id_usuaria de USUARIA.

| Colunas | Descrição | Tipo de Dado | Tamanho | Null | PK | FK | Unique | Identity | Default | Check |
| ------- | --------- | ------------ | ------- | ---- | -- | -- | ------ | -------- | ------- | ----- |
| id_usuaria | identificação da paciente | INTEGER |  | &#9744; | &#9745; | &#9745; | &#9744; | &#9744; |  |  |
| dt_nasc | data de nascimento | DATE |  | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |

---
**Tabela** : PERFIL_PROFISSIONAL

*Descrição* : Armazena as informações profissionais da psicóloga

*Observações* :

*Restrições de integridade* :

- `PK_PERFIL_PROFISSIONAL`: a chave primária é id_usuaria.
- `FK_PERFIL_PROFISSIONAL_USUARIA`: id_usuaria referencia id_usuaria de USUARIA.

| Colunas | Descrição | Tipo de Dado | Tamanho | Null | PK | FK | Unique | Identity | Default | Check |
| ------- | --------- | ------------ | ------- | ---- | -- | -- | ------ | -------- | ------- | ----- |
| id_usuaria | identificação do perfil profissional | INTEGER |  | &#9744; | &#9745; | &#9745; | &#9744; | &#9744; |  |  |
| UF | unidade federativa de atuação | CHAR | 2 | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |
| cidade | cidade de atuação | VARCHAR | 100 | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |
| inst_formacao | instituição de formação | VARCHAR | 150 | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |
| abordagem | abordagem teórica | VARCHAR | 100 | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |
| comprovante_pos | documento da pós-graduação | VARCHAR | 255 | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |
| tem_pos | indica se possui pós-graduação ou especialização | BOOLEAN |  | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |
| motivacao | o que a faz querer atuar no projeto | TEXT |  | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |

---
**Tabela** : PERFIL_PACIENTE

*Descrição* : Armazena as informações fornecidas pela paciente

*Observações* :

*Restrições de integridade* :

- `PK_PERFIL_PACIENTE`: a chave primária é id_usuaria.
- `FK_PERFIL_PACIENTE_USUARIA`: id_usuaria referencia id_usuaria de USUARIA.
- `FK_PERFIL_PACIENTE_CANAL_SEGURO`: id_canal_seguro referencia id_canal_seguro de CANAL_SEGURO.
- `FK_PERFIL_PACIENTE_OBJETIVOS`: id_objetivo_atendimento referencia id_objetivo_atendimento de OBJETIVOS_ATENDIMENTO.
- `FK_PERFIL_PACIENTE_SENTIMENTOS`: id_sentimentos_recentes referencia id_sentimentos_recentes de SENTIMENTOS_RECENTES.

| Colunas | Descrição | Tipo de Dado | Tamanho | Null | PK | FK | Unique | Identity | Default | Check |
| ------- | --------- | ------------ | ------- | ---- | -- | -- | ------ | -------- | ------- | ----- |
| id_usuaria | identificação do perfil da paciente | INTEGER |  | &#9744; | &#9745; | &#9745; | &#9744; | &#9744; |  |  |
| pd_receber_msg | indica se a paciente pode receber mensagem no momento | BOOLEAN |  | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |
| risco_imediato | indica se há risco imediato para a paciente | BOOLEAN |  | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |
| seguranca_casa | indica se a paciente está segura em casa hoje | BOOLEAN |  | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |
| id_canal_seguro | canal seguro escolhido para contato | INTEGER |  | &#9744; | &#9744; | &#9745; | &#9744; | &#9744; |  |  |
| id_objetivo_atendimento | objetivo de atendimento informado pela paciente | INTEGER |  | &#9744; | &#9744; | &#9745; | &#9744; | &#9744; |  |  |
| id_sentimentos_recentes | sentimento recente informado pela paciente | INTEGER |  | &#9744; | &#9744; | &#9745; | &#9744; | &#9744; |  |  |

---
**Tabela** : CANAL_SEGURO

*Descrição* : Armazena os canais seguros disponíveis para contato com a paciente

*Observações* :

*Restrições de integridade* :

- `PK_CANAL_SEGURO`: a chave primária é id_canal_seguro.

| Colunas | Descrição | Tipo de Dado | Tamanho | Null | PK | FK | Unique | Identity | Default | Check |
| ------- | --------- | ------------ | ------- | ---- | -- | -- | ------ | -------- | ------- | ----- |
| id_canal_seguro | identificação do canal seguro | INTEGER |  | &#9744; | &#9745; | &#9744; | &#9744; | &#9745; |  |  |
| nome | nome do canal seguro | VARCHAR | 150 | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |

---
**Tabela** : OBJETIVOS_ATENDIMENTO

*Descrição* : Armazena os objetivos de atendimento disponíveis para seleção pela paciente

*Observações* :

*Restrições de integridade* :

- `PK_OBJETIVOS_ATENDIMENTO`: a chave primária é id_objetivo_atendimento.

| Colunas | Descrição | Tipo de Dado | Tamanho | Null | PK | FK | Unique | Identity | Default | Check |
| ------- | --------- | ------------ | ------- | ---- | -- | -- | ------ | -------- | ------- | ----- |
| id_objetivo_atendimento | identificação do objetivo de atendimento | INTEGER |  | &#9744; | &#9745; | &#9744; | &#9744; | &#9745; |  |  |
| nome | descrição do objetivo de atendimento | VARCHAR | 150 | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |

---
**Tabela** : SENTIMENTOS_RECENTES

*Descrição* : Armazena os sentimentos recentes disponíveis para seleção pela paciente

*Observações* :

*Restrições de integridade* :

- `PK_SENTIMENTOS_RECENTES`: a chave primária é id_sentimentos_recentes.

| Colunas | Descrição | Tipo de Dado | Tamanho | Null | PK | FK | Unique | Identity | Default | Check |
| ------- | --------- | ------------ | ------- | ---- | -- | -- | ------ | -------- | ------- | ----- |
| id_sentimentos_recentes | identificação do sentimento recente | INTEGER |  | &#9744; | &#9745; | &#9744; | &#9744; | &#9745; |  |  |
| nome | nome do sentimento recente | VARCHAR | 150 | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |

---
**Tabela** : DISPONIBILIDADE

*Descrição* : Armazena as datas e horários em que a psicóloga está disponível

*Observações* :

*Restrições de integridade* :

- `PK_DISPONIBILIDADE`: a chave primária é id_disponibilidade.
- `FK_DISPONIBILIDADE_PSICOLOGA`: id_usuaria referencia id_usuaria de PSICOLOGA.

| Colunas | Descrição | Tipo de Dado | Tamanho | Null | PK | FK | Unique | Identity | Default | Check |
| ------- | --------- | ------------ | ------- | ---- | -- | -- | ------ | -------- | ------- | ----- |
| id_disponibilidade | identificação da disponibilidade | INTEGER |  | &#9744; | &#9745; | &#9744; | &#9744; | &#9745; |  |  |
| dt_hr | data e hora disponíveis | TIMESTAMP |  | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |
| id_usuaria | psicóloga disponível no horário | INTEGER |  | &#9744; | &#9744; | &#9745; | &#9744; | &#9744; |  |  |

---
**Tabela** : CONSULTA

*Descrição* : Armazena as consultas solicitadas pela paciente e realizadas pela psicóloga

*Observações* :

*Restrições de integridade* :

- `PK_CONSULTA`: a chave primária é id_consulta.
- `FK_CONSULTA_PACIENTE`: id_usuaria_paciente referencia id_usuaria de PACIENTE.
- `FK_CONSULTA_PSICOLOGA`: id_usuaria_psicologa referencia id_usuaria de PSICOLOGA.

| Colunas | Descrição | Tipo de Dado | Tamanho | Null | PK | FK | Unique | Identity | Default | Check |
| ------- | --------- | ------------ | ------- | ---- | -- | -- | ------ | -------- | ------- | ----- |
| id_consulta | identificação da consulta | INTEGER |  | &#9744; | &#9745; | &#9744; | &#9744; | &#9745; |  |  |
| status | situação atual da consulta | VARCHAR | 50 | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  | IN ('CONFIRMADA','REALIZADA','CANCELADA','REAGENDADA') |
| dt_hr | data e hora da consulta | TIMESTAMP |  | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |
| id_usuaria_paciente | paciente que solicitou a consulta | INTEGER |  | &#9744; | &#9744; | &#9745; | &#9744; | &#9744; |  |  |
| id_usuaria_psicologa | psicóloga responsável pela consulta | INTEGER |  | &#9744; | &#9744; | &#9745; | &#9744; | &#9744; |  |  |

---
**Tabela** : FEEDBACK

*Descrição* : Armazena Feedback referente ao atendimento

*Observações* :

*Restrições de integridade* :

- `PK_FEEDBACK`: a chave primária é id_feedback.
- `FK_FEEDBACK_CONSULTA`: id_consulta referencia id_consulta de CONSULTA.
- `UQ_FEEDBACK_CONSULTA`: uma consulta só pode ter um feedback.

| Colunas | Descrição | Tipo de Dado | Tamanho | Null | PK | FK | Unique | Identity | Default | Check |
| ------- | --------- | ------------ | ------- | ---- | -- | -- | ------ | -------- | ------- | ----- |
| id_feedback | identificação do feedback | INTEGER |  | &#9744; | &#9745; | &#9744; | &#9744; | &#9745; |  |  |
| nota | valor atribuído ao feedback | INTEGER |  | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  | BETWEEN 1 AND 5 |
| descricao | texto relacionado ao feedback | TEXT |  | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |
| id_consulta | consulta avaliada | INTEGER |  | &#9745; | &#9744; | &#9745; | &#9745; | &#9744; |  |  |

---
**Tabela** : ALTERACAO

*Descrição* : Armazena as possíveis alterações em consulta

*Observações* :

*Restrições de integridade* :

- `PK_ALTERACAO`: a chave primária é id_alteracao.
- `FK_ALTERACAO_CONSULTA`: id_consulta referencia id_consulta de CONSULTA.

| Colunas | Descrição | Tipo de Dado | Tamanho | Null | PK | FK | Unique | Identity | Default | Check |
| ------- | --------- | ------------ | ------- | ---- | -- | -- | ------ | -------- | ------- | ----- |
| id_alteracao | identificação da alteração | INTEGER |  | &#9744; | &#9745; | &#9744; | &#9744; | &#9745; |  |  |
| tipo | tipo de alteração | VARCHAR | 50 | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |
| descricao | motivo da alteração | TEXT |  | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |
| documento | documento apresentado para justificar | VARCHAR | 255 | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |
| status | situação da alteração | VARCHAR | 50 | &#9744; | &#9744; | &#9744; | &#9744; | &#9744; |  |  |
| id_consulta | consulta que sofreu alteração | INTEGER |  | &#9744; | &#9744; | &#9745; | &#9744; | &#9744; |  |  |