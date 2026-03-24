create sequence law.docs_id_seq;

alter sequence law.docs_id_seq owner to postgres;

alter sequence law.docs_id_seq owned by law.docs.id;

