create sequence temp.balance_id_seq;

alter sequence temp.balance_id_seq owner to postgres;

alter sequence temp.balance_id_seq owned by temp.balance.id;

