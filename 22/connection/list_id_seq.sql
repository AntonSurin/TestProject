create sequence connection.list_id_seq;

alter sequence connection.list_id_seq owner to postgres;

alter sequence connection.list_id_seq owned by connection.list.id;

