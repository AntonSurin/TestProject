create sequence bank.bank_exchange_to_batch_id_seq;

alter sequence bank.bank_exchange_to_batch_id_seq owner to postgres;

alter sequence bank.bank_exchange_to_batch_id_seq owned by bank.bank_exchange_to_batch.id;

