-- Primeiro utilizador de demonstração (email + hash bcrypt cost 12, igual à API).
-- Executar na base já criada e depois das tabelas existirem (auth_users).
-- Password em texto claro: teste — apenas para dev / primeira configuração; altera em produção.
--
-- Alternativa sem SQL: npm run db:seed-demo-user (usa .env e bcrypt em tempo real).

INSERT INTO auth_users (email, password_hash) VALUES (
  'teste@teste.pt',
  '$2b$12$VAzdfZX6WTH9NDsivPHTju5OkAVoV0qdGgsyUsna.FEyf8JIclOsK'
) ON DUPLICATE KEY UPDATE password_hash = VALUES(password_hash);
