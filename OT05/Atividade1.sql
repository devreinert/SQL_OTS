-- 1. Cria a tabela 'endereco' primeiro, pois ela será referenciada
CREATE TABLE endereco (
    idendereco INT PRIMARY KEY,
    rua VARCHAR(45),
    bairro VARCHAR(45),
    numero INT,
    cidade VARCHAR(45)
);

-- 2. Cria a tabela 'vendedor' com a chave estrangeira apontando para 'endereco'
CREATE TABLE vendedor (
    idvendedor INT PRIMARY KEY,
    nome VARCHAR(45),
    salario FLOAT,
    data_nasc DATE,
    idendereco INT UNIQUE,
    CONSTRAINT fk_endereco FOREIGN KEY (idendereco)
        REFERENCES endereco(idendereco)
);