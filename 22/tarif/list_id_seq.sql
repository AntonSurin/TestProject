create sequence tarif.list_id_seq;

alter sequence tarif.list_id_seq owner to postgres;

alter sequence tarif.list_id_seq owned by tarif.list.id;

