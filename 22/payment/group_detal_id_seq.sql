create sequence payment.group_detal_id_seq;

alter sequence payment.group_detal_id_seq owner to postgres;

alter sequence payment.group_detal_id_seq owned by payment.group_detal.id;

