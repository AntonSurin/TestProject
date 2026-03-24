create sequence law.movement_document_id_seq;

alter sequence law.movement_document_id_seq owner to postgres;

alter sequence law.movement_document_id_seq owned by law.movement_document.id;

