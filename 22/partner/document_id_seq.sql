create sequence partner.document_id_seq;

alter sequence partner.document_id_seq owner to postgres;

alter sequence partner.document_id_seq owned by partner.document.id;

