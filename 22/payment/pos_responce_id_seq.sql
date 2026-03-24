create sequence payment.pos_responce_id_seq;

alter sequence payment.pos_responce_id_seq owner to postgres;

alter sequence payment.pos_responce_id_seq owned by payment.pos_responce.id;

