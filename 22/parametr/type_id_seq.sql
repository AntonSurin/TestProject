create sequence parametr.type_id_seq;

alter sequence parametr.type_id_seq owner to postgres;

alter sequence parametr.type_id_seq owned by parametr.type.id;

