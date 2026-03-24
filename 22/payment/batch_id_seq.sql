create sequence payment.batch_id_seq;

alter sequence payment.batch_id_seq owner to postgres;

alter sequence payment.batch_id_seq owned by payment.batch.id;

