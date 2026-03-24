create sequence parametr.account_id_seq;

alter sequence parametr.account_id_seq owner to postgres;

alter sequence parametr.account_id_seq owned by parametr.account.id;

