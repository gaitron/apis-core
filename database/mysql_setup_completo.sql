-- =============================================================================
-- apis-core — setup MySQL completo (base + auth_users + demo_items + seed demo)
-- =============================================================================
-- Ordem neste ficheiro: 0) criar base  1) auth_users  2) demo_items  3) utilizador demo
-- Idempotente: CREATE DATABASE / TABLE IF NOT EXISTS e INSERT ... ON DUPLICATE KEY.
-- =============================================================================

CREATE DATABASE IF NOT EXISTS `apis-core`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `apis-core`;

-- -----------------------------------------------------------------------------
-- Passo 2 — Utilizadores de autenticação (login / JWT na app)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS auth_users (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  email VARCHAR(255) NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_auth_users_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Passo 3 — Itens de demonstração CRUD (FK para auth_users)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS demo_items (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_id INT UNSIGNED NOT NULL,
  title VARCHAR(255) NOT NULL,
  content TEXT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_demo_items_user (user_id),
  CONSTRAINT fk_demo_items_user FOREIGN KEY (user_id) REFERENCES auth_users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Passo 4 (opcional) — utilizador de demonstração teste@teste.pt / teste (bcrypt 12)
-- -----------------------------------------------------------------------------
INSERT INTO auth_users (email, password_hash) VALUES (
  'teste@teste.pt',
  '$2b$12$VAzdfZX6WTH9NDsivPHTju5OkAVoV0qdGgsyUsna.FEyf8JIclOsK'
) ON DUPLICATE KEY UPDATE password_hash = VALUES(password_hash);

-- =============================================================================
-- Após correr este script: podes ainda criar utilizadores com npm run db:create-user
-- ou npm run db:seed-demo-user, ou POST /api/auth/register se AUTH_ALLOW_REGISTER=true.
-- =============================================================================
