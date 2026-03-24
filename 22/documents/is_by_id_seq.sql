create sequence documents.is_by_id_seq;

alter sequence documents.is_by_id_seq owner to postgres;

alter sequence documents.is_by_id_seq owned by documents.is_by.id;

