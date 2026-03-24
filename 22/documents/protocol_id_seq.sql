create sequence documents.protocol_id_seq;

alter sequence documents.protocol_id_seq owner to postgres;

alter sequence documents.protocol_id_seq owned by documents.protocol.id;

