create sequence input.list_id_seq;

alter sequence input.list_id_seq owner to postgres;

alter sequence input.list_id_seq owned by input.list.id;

