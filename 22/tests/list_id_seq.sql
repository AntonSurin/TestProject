create sequence tests.list_id_seq;

alter sequence tests.list_id_seq owner to postgres;

alter sequence tests.list_id_seq owned by tests.list.id;

