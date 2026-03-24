create sequence utility.documents_id_seq;

alter sequence utility.documents_id_seq owner to postgres;

alter sequence utility.documents_id_seq owned by utility.documents.id;

