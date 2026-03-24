create sequence bank.registry_payment_id_seq;

alter sequence bank.registry_payment_id_seq owner to postgres;

alter sequence bank.registry_payment_id_seq owned by bank.registry_payment.id;

