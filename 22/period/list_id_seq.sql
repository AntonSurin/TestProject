create sequence period.list_id_seq;

alter sequence period.list_id_seq owner to postgres;

alter sequence period.list_id_seq owned by period.list.id;

