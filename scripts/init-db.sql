-- Initialize database for Java Learner project
-- This script runs automatically when PostgreSQL container starts

-- Create additional databases for different phases
CREATE DATABASE IF NOT EXISTS spring_learning;
CREATE DATABASE IF NOT EXISTS wallet_backend;

-- Create a test user with limited permissions (best practice)
CREATE USER IF NOT EXISTS testuser WITH PASSWORD 'testpass';

-- Grant privileges
GRANT ALL PRIVILEGES ON DATABASE wallet_dev TO devuser;
GRANT ALL PRIVILEGES ON DATABASE spring_learning TO devuser;
GRANT ALL PRIVILEGES ON DATABASE wallet_backend TO devuser;

-- Connect to wallet_dev database
\c wallet_dev;

-- Create schema for organized tables
CREATE SCHEMA IF NOT EXISTS wallet;
CREATE SCHEMA IF NOT EXISTS learning;

-- Example table for Phase 3: Spring Boot learning
CREATE TABLE IF NOT EXISTS learning.users (
    id BIGSERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Example table for Phase 4: Wallet backend
CREATE TABLE IF NOT EXISTS wallet.wallets (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id BIGINT NOT NULL,
    name VARCHAR(100),
    encrypted_mnemonic TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS wallet.accounts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    wallet_id UUID NOT NULL REFERENCES wallet.wallets(id) ON DELETE CASCADE,
    chain_id INT NOT NULL,
    derivation_path VARCHAR(100) NOT NULL,
    address VARCHAR(42) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(address, chain_id)
);

CREATE TABLE IF NOT EXISTS wallet.transactions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    account_id UUID NOT NULL REFERENCES wallet.accounts(id),
    tx_hash VARCHAR(66) UNIQUE,
    from_address VARCHAR(42) NOT NULL,
    to_address VARCHAR(42) NOT NULL,
    value NUMERIC(78, 0) NOT NULL, -- Wei/smallest unit
    gas_limit BIGINT,
    gas_price BIGINT,
    nonce BIGINT NOT NULL,
    status VARCHAR(20) NOT NULL, -- PENDING, SENT, MINED, FINALIZED, FAILED
    chain_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes for common queries
CREATE INDEX IF NOT EXISTS idx_users_username ON learning.users(username);
CREATE INDEX IF NOT EXISTS idx_users_email ON learning.users(email);
CREATE INDEX IF NOT EXISTS idx_wallets_user_id ON wallet.wallets(user_id);
CREATE INDEX IF NOT EXISTS idx_accounts_wallet_id ON wallet.accounts(wallet_id);
CREATE INDEX IF NOT EXISTS idx_accounts_address ON wallet.accounts(address);
CREATE INDEX IF NOT EXISTS idx_transactions_account_id ON wallet.transactions(account_id);
CREATE INDEX IF NOT EXISTS idx_transactions_tx_hash ON wallet.transactions(tx_hash);
CREATE INDEX IF NOT EXISTS idx_transactions_status ON wallet.transactions(status);

-- Create a function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create triggers for updated_at
CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON learning.users
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_wallets_updated_at BEFORE UPDATE ON wallet.wallets
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_transactions_updated_at BEFORE UPDATE ON wallet.transactions
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Insert sample data for testing
INSERT INTO learning.users (username, email, password_hash) VALUES
    ('testuser', 'test@example.com', '$2a$10$DUMMY_BCRYPT_HASH'),
    ('alice', 'alice@example.com', '$2a$10$DUMMY_BCRYPT_HASH'),
    ('bob', 'bob@example.com', '$2a$10$DUMMY_BCRYPT_HASH')
ON CONFLICT (username) DO NOTHING;

-- Success message
SELECT 'Database initialized successfully!' AS message;
