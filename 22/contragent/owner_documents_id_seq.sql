create sequence contragent.owner_documents_id_seq;

alter sequence contragent.owner_documents_id_seq owner to postgres;

alter sequence contragent.owner_documents_id_seq owned by contragent.owner_documents.id;

