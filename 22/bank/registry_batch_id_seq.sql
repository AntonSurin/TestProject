create sequence bank.registry_batch_id_seq;

alter sequence bank.registry_batch_id_seq owner to postgres;

alter sequence bank.registry_batch_id_seq owned by bank.registry_batch.id;

