create sequence payment.balance_id_seq;

alter sequence payment.balance_id_seq owner to postgres;

alter sequence payment.balance_id_seq owned by payment.balance.id;

