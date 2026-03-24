create sequence documents.charter_protocol_id_seq;

alter sequence documents.charter_protocol_id_seq owner to postgres;

alter sequence documents.charter_protocol_id_seq owned by documents.charter_protocol.id;

