create sequence organization.signature_id_seq;

alter sequence organization.signature_id_seq owner to postgres;

alter sequence organization.signature_id_seq owned by organization.signature.id;

