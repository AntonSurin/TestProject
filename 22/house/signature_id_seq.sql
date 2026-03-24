create sequence house.signature_id_seq;

alter sequence house.signature_id_seq owner to postgres;

alter sequence house.signature_id_seq owned by house.signature.id;

