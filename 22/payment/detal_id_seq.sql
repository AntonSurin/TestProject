create sequence payment.detal_id_seq;

alter sequence payment.detal_id_seq owner to postgres;

alter sequence payment.detal_id_seq owned by payment.detal.id;

