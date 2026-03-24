create sequence payment.list_id_seq;

alter sequence payment.list_id_seq owner to postgres;

alter sequence payment.list_id_seq owned by payment.list.id;

