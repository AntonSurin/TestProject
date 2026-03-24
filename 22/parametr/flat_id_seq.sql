create sequence parametr.flat_id_seq;

alter sequence parametr.flat_id_seq owner to postgres;

alter sequence parametr.flat_id_seq owned by parametr.flat.id;

