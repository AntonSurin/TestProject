create sequence contragent.account_id_seq;

alter sequence contragent.account_id_seq owner to postgres;

alter sequence contragent.account_id_seq owned by contragent.account.id;

