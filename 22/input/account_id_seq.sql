create sequence input.account_id_seq;

alter sequence input.account_id_seq owner to postgres;

alter sequence input.account_id_seq owned by input.account.id;

