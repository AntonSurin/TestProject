create sequence flat.anotation_id_seq;

alter sequence flat.anotation_id_seq owner to postgres;

alter sequence flat.anotation_id_seq owned by flat.anotation.id;

