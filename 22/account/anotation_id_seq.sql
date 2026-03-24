create sequence account.anotation_id_seq;

alter sequence account.anotation_id_seq owner to postgres;

alter sequence account.anotation_id_seq owned by account.anotation.id;

