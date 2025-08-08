CREATE DATABASE bancoch;
USE bancoch;

CREATE TABLE pessoa (
  codigo INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(100),
  telefone VARCHAR(20),
  rua VARCHAR(100),
  numero VARCHAR(10),
  cidade VARCHAR(50),
  estado VARCHAR(2),
  PRIMARY KEY (codigo)
);

CREATE TABLE pessoafisica (
  codigo INT NOT NULL,
  rg VARCHAR(20),
  cpf VARCHAR(14),
  PRIMARY KEY (codigo),
  FOREIGN KEY (codigo) REFERENCES pessoa(codigo)
);

CREATE TABLE pessoajuridica (
  codigo INT NOT NULL,
  cnpj VARCHAR(18),
  PRIMARY KEY (codigo),
  FOREIGN KEY (codigo) REFERENCES pessoa(codigo)
);

CREATE TABLE conta (
  numero INT NOT NULL AUTO_INCREMENT,
  data_abertura DATE,
  data_fechamento DATE,
  senha VARCHAR(20),
  saldo DECIMAL(10,2),
  codigo_pessoa INT,
  PRIMARY KEY (numero),
  FOREIGN KEY (codigo_pessoa) REFERENCES pessoa(codigo)
);

CREATE TABLE poupanca (
  numero INT NOT NULL,
  data_aniversario DATE,
  PRIMARY KEY (numero),
  FOREIGN KEY (numero) REFERENCES conta(numero)
);

CREATE TABLE contaespecial (
  numero INT NOT NULL,
  limite DECIMAL(10,2),
  PRIMARY KEY (numero),
  FOREIGN KEY (numero) REFERENCES conta(numero)
);

CREATE TABLE tipomovimento (
  codigo INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(50),
  PRIMARY KEY (codigo)
);

CREATE TABLE movimento (
  numero INT NOT NULL AUTO_INCREMENT,
  hora TIME,
  data DATE,
  valor DECIMAL(10,2),
  numero_conta INT,
  codigo_tipo INT,
  PRIMARY KEY (numero),
  FOREIGN KEY (numero_conta) REFERENCES conta(numero),
  FOREIGN KEY (codigo_tipo) REFERENCES tipomovimento(codigo)
);
INSERT INTO tipomovimento (nome) VALUES ('Crédito'), ('Débito');
