create sequence counter.list_id_seq;

alter sequence counter.list_id_seq owner to postgres;

alter sequence counter.list_id_seq owned by counter.list.id;

