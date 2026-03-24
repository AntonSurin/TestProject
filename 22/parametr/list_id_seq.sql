create sequence parametr.list_id_seq;

alter sequence parametr.list_id_seq owner to postgres;

alter sequence parametr.list_id_seq owned by parametr.list.id;

