create sequence "1c".operation_document_id_seq;

alter sequence "1c".operation_document_id_seq owner to postgres;

alter sequence "1c".operation_document_id_seq owned by "1c".operation_document.id;

