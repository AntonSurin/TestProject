create sequence domyland.account_id_seq;

alter sequence domyland.account_id_seq owner to postgres;

alter sequence domyland.account_id_seq owned by domyland.account.id;

