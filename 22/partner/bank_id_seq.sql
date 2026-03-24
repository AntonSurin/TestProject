create sequence partner.bank_id_seq;

alter sequence partner.bank_id_seq owner to postgres;

alter sequence partner.bank_id_seq owned by partner.bank.id;

