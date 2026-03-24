create sequence documents.storage_id_seq;

alter sequence documents.storage_id_seq owner to postgres;

alter sequence documents.storage_id_seq owned by documents.storage.id;

