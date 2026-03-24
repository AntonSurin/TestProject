create sequence input.parametr_id_seq;

alter sequence input.parametr_id_seq owner to postgres;

alter sequence input.parametr_id_seq owned by input.parametr.id;

