CREATE SCHEMA IF NOT EXISTS atividades;

CREATE TABLE atividades.usuario (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100),
    email VARCHAR(100),
    senha VARCHAR(100)
);

CREATE TABLE atividades.lista_tarefa (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100),
    descricao VARCHAR(255)
);

CREATE TABLE atividades.tarefa (
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(100),
    descricao VARCHAR(255),
    status VARCHAR(50),
    prioridade VARCHAR(50),
    data_criacao TIMESTAMP,
    data_atualizacao TIMESTAMP,
    data_conclusao TIMESTAMP,
    lista_id INTEGER,
    usuario_id INTEGER,

    CONSTRAINT fk_tarefa_lista FOREIGN KEY (lista_id) REFERENCES atividades.lista_tarefa(id),
    CONSTRAINT fk_tarefa_usuario FOREIGN KEY (usuario_id) REFERENCES atividades.usuario(id)
);

CREATE TABLE atividades.usuario_tarefa (
    id SERIAL PRIMARY KEY,
    tarefa_id INTEGER NOT NULL,
    usuario_id INTEGER NOT NULL,

    CONSTRAINT fk_usuario_tarefa_tarefa FOREIGN KEY (tarefa_id) REFERENCES atividades.tarefa(id),
    CONSTRAINT fk_usuario_tarefa_usuario FOREIGN KEY (usuario_id) REFERENCES atividades.usuario(id)
);
