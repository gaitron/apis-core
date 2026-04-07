-- =============================================================================
-- Passo 1 — Criar a base de dados `apis-core`
-- =============================================================================
-- Executa primeiro, com um utilizador MySQL que tenha privilégio CREATE (ex.: root
-- ou utilizador de administração na Aiven / cloud).
-- Depois: corre o script completo ou os scripts de tabelas na ordem indicada.
-- =============================================================================

CREATE DATABASE IF NOT EXISTS `apis-core`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
