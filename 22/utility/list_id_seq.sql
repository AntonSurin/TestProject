create sequence utility.list_id_seq;

alter sequence utility.list_id_seq owner to postgres;

alter sequence utility.list_id_seq owned by utility.list.id;

