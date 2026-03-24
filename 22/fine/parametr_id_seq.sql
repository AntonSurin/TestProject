create sequence fine.parametr_id_seq;

alter sequence fine.parametr_id_seq owner to postgres;

alter sequence fine.parametr_id_seq owned by fine.parametr.id;

