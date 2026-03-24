create sequence documents.kind_id_seq;

alter sequence documents.kind_id_seq owner to postgres;

alter sequence documents.kind_id_seq owned by documents.kind.id;

