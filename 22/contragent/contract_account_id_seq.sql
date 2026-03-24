create sequence contragent.contract_account_id_seq;

alter sequence contragent.contract_account_id_seq owner to postgres;

alter sequence contragent.contract_account_id_seq owned by contragent.contract_account.id;

