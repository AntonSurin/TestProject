create sequence partner.balance_id_seq;

alter sequence partner.balance_id_seq owner to postgres;

alter sequence partner.balance_id_seq owned by partner.balance.id;

