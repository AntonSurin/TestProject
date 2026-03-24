create sequence documents.charter_id_seq;

alter sequence documents.charter_id_seq owner to postgres;

alter sequence documents.charter_id_seq owned by documents.charter.id;

