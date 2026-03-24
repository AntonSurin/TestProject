create sequence documents.attachment_charter_protocol_id_seq;

alter sequence documents.attachment_charter_protocol_id_seq owner to postgres;

alter sequence documents.attachment_charter_protocol_id_seq owned by documents.attachment_charter_protocol.id;

