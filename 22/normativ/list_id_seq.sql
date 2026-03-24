create sequence normativ.list_id_seq;

alter sequence normativ.list_id_seq owner to postgres;

alter sequence normativ.list_id_seq owned by normativ.list.id;

