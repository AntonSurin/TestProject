create sequence house.anotation_id_seq;

alter sequence house.anotation_id_seq owner to postgres;

alter sequence house.anotation_id_seq owned by house.anotation.id;

