create sequence house.account_id_seq;

alter sequence house.account_id_seq owner to postgres;

alter sequence house.account_id_seq owned by house.account.id;

