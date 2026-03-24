create sequence payment.temp_payment_from1c_id_seq;

alter sequence payment.temp_payment_from1c_id_seq owner to postgres;

alter sequence payment.temp_payment_from1c_id_seq owned by payment.temp_payment_from_1c.id;

