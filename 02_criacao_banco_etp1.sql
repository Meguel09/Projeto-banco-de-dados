-- Criar banco de dados (ajuste conforme seu SGBD)
-- CREATE DATABASE sistema_vendas;
-- USE sistema_vendas;

-- Tabela FUNCIONARIO
CREATE TABLE FUNCIONARIO (
    Codigo INT PRIMARY KEY,
    CPF CHAR(11) NOT NULL UNIQUE,
    Nome VARCHAR(100) NOT NULL,
    Data_nascimento DATE NOT NULL,
    Pais VARCHAR(50) NOT NULL,
    Estado VARCHAR(50) NOT NULL,
    Cidade VARCHAR(50) NOT NULL,
    Bairro VARCHAR(50) NOT NULL,
    Rua VARCHAR(100) NOT NULL,
    Numero INT NOT NULL
);

-- Tabela TEL_FUNCIONARIO (telefone multi-valorado - até 2 números)
CREATE TABLE TEL_FUNCIONARIO (
    Codigo_funcionario INT NOT NULL,
    Numero_telefone VARCHAR(15) NOT NULL,
    PRIMARY KEY (Codigo_funcionario, Numero_telefone),
    FOREIGN KEY (Codigo_funcionario) REFERENCES FUNCIONARIO(Codigo) ON DELETE CASCADE
);

-- Tabela CLIENTE
CREATE TABLE CLIENTE (
    ID INT PRIMARY KEY,
    CPF CHAR(11) NOT NULL UNIQUE,
    Nome VARCHAR(100) NOT NULL,
    Data_nascimento DATE NOT NULL,
    Pais VARCHAR(50) NOT NULL,
    Estado VARCHAR(50) NOT NULL,
    Cidade VARCHAR(50) NOT NULL,
    Bairro VARCHAR(50) NOT NULL,
    Rua VARCHAR(100) NOT NULL,
    Numero INT NOT NULL
);

-- Tabela TEL_CLIENTE (telefone multi-valorado - até 2 números)
CREATE TABLE TEL_CLIENTE (
    ID_cliente INT NOT NULL,
    Numero_telefone VARCHAR(15) NOT NULL,
    PRIMARY KEY (ID_cliente, Numero_telefone),
    FOREIGN KEY (ID_cliente) REFERENCES CLIENTE(ID) ON DELETE CASCADE
);

-- Tabela FORNECEDOR
CREATE TABLE FORNECEDOR (
    CNPJ CHAR(14) PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Data_nascimento DATE NOT NULL,
    Pais VARCHAR(50) NOT NULL,
    Estado VARCHAR(50) NOT NULL,
    Cidade VARCHAR(50) NOT NULL,
    Bairro VARCHAR(50) NOT NULL,
    Rua VARCHAR(100) NOT NULL,
    Numero INT NOT NULL
);

-- Tabela TEL_FORNECEDOR (telefone multi-valorado - até 2 números)
CREATE TABLE TEL_FORNECEDOR (
    CNPJ_fornecedor CHAR(14) NOT NULL,
    Numero_telefone VARCHAR(15) NOT NULL,
    PRIMARY KEY (CNPJ_fornecedor, Numero_telefone),
    FOREIGN KEY (CNPJ_fornecedor) REFERENCES FORNECEDOR(CNPJ) ON DELETE CASCADE
);

-- Tabela SETOR
CREATE TABLE SETOR (
    Codigo INT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Descricao VARCHAR(255)
);

-- Tabela FUNCIONARIO_SETOR (relacionamento N:N entre Funcionário e Setor)
CREATE TABLE FUNCIONARIO_SETOR (
    Codigo_funcionario INT NOT NULL,
    Codigo_setor INT NOT NULL,
    PRIMARY KEY (Codigo_funcionario, Codigo_setor),
    FOREIGN KEY (Codigo_funcionario) REFERENCES FUNCIONARIO(Codigo) ON DELETE CASCADE,
    FOREIGN KEY (Codigo_setor) REFERENCES SETOR(Codigo) ON DELETE CASCADE
);

-- Tabela CARTAO_FIDELIDADE (relacionamento 1:1 com Cliente)
CREATE TABLE CARTAO_FIDELIDADE (
    Numero_cartao INT PRIMARY KEY,
    ID_cliente INT NOT NULL UNIQUE,
    Data_emissao DATE NOT NULL,
    Pontos INT DEFAULT 0,
    FOREIGN KEY (ID_cliente) REFERENCES CLIENTE(ID) ON DELETE CASCADE
);

-- Tabela VENDA (relacionamento 1:N entre Funcionário e Cliente)
CREATE TABLE VENDA (
    Codigo_venda INT PRIMARY KEY,
    Codigo_funcionario INT NOT NULL,
    ID_cliente INT NOT NULL,
    Data_venda DATE NOT NULL,
    Valor_total DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (Codigo_funcionario) REFERENCES FUNCIONARIO(Codigo) ON DELETE RESTRICT,
    FOREIGN KEY (ID_cliente) REFERENCES CLIENTE(ID) ON DELETE RESTRICT
);

-- Tabela COMPRA (relacionamento entre Funcionário e Fornecedor - transações de entrada)
CREATE TABLE COMPRA (
    Codigo_compra INT PRIMARY KEY,
    Codigo_funcionario INT NOT NULL,
    CNPJ_fornecedor CHAR(14) NOT NULL,
    Data_compra DATE NOT NULL,
    Valor_total DECIMAL(10,2) NOT NULL,
    Numero_nota_fiscal VARCHAR(50),
    FOREIGN KEY (Codigo_funcionario) REFERENCES FUNCIONARIO(Codigo) ON DELETE RESTRICT,
    FOREIGN KEY (CNPJ_fornecedor) REFERENCES FORNECEDOR(CNPJ) ON DELETE RESTRICT
);

-- Índices para melhorar performance
CREATE INDEX idx_funcionario_cpf ON FUNCIONARIO(CPF);
CREATE INDEX idx_cliente_cpf ON CLIENTE(CPF);
CREATE INDEX idx_venda_funcionario ON VENDA(Codigo_funcionario);
CREATE INDEX idx_venda_cliente ON VENDA(ID_cliente);
CREATE INDEX idx_venda_data ON VENDA(Data_venda);
CREATE INDEX idx_compra_funcionario ON COMPRA(Codigo_funcionario);
CREATE INDEX idx_compra_fornecedor ON COMPRA(CNPJ_fornecedor);
CREATE INDEX idx_compra_data ON COMPRA(Data_compra);
CREATE INDEX idx_cartao_cliente ON CARTAO_FIDELIDADE(ID_cliente);

