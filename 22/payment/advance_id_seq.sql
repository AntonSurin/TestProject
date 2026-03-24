create sequence payment.advance_id_seq;

alter sequence payment.advance_id_seq owner to postgres;

alter sequence payment.advance_id_seq owned by payment.advance.id;

