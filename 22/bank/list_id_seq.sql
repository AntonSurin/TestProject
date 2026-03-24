create sequence bank.list_id_seq;

alter sequence bank.list_id_seq owner to postgres;

alter sequence bank.list_id_seq owned by bank.list.id;

