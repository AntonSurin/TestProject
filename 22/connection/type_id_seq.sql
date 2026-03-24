create sequence connection.type_id_seq;

alter sequence connection.type_id_seq owner to postgres;

alter sequence connection.type_id_seq owned by connection.type.id;

