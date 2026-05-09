
INSERT INTO atividades.usuario ( nome, email)
VALUES ( 'João', 'joao@email.com');

INSERT INTO atividades.lista_tarefa ( nome, descricao)
VALUES ( 'Manutenção', 'Conserto de materiais danificados');

INSERT INTO atividades.tarefa (
    titulo,
    descricao,
    data_criacao,
    status,
    prioridade,
    lista_id,
    usuario_id
)
VALUES (
    'Estudar Spring Boot',
    'Aprender JPA e Hibernate',
    NOW(),
    'PENDENTE',
    'ALTA',
    1,
    1
);

INSERT INTO atividades.usuario_tarefa ( tarefa_id, usuario_id)
VALUES ( 1, 1);