create sequence adress.settlement_id_seq;

alter sequence adress.settlement_id_seq owner to postgres;

alter sequence adress.settlement_id_seq owned by adress.settlement.id;

