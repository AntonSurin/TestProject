create sequence adress.account_id_seq;

alter sequence adress.account_id_seq owner to postgres;

alter sequence adress.account_id_seq owned by adress.account.id;

