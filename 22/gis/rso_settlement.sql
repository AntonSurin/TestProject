create table gis.rso_settlement
(
    id                  integer default nextval('gis.rso_settlement_id_seq'::regclass) not null
        constraint pk_rso_settlement
            primary key,
    contract_id         integer                                                        not null
        constraint fk_rso_settlement_rso_contract
            references gis.rso_contract,
    period              timestamp(3)                                                   not null,
    status_gis          integer                                                        not null,
    reason_of_annulment varchar(200),
    name_file           varchar(200),
    description_file    varchar(200),
    guid_file           uuid,
    hash_file           varchar(200),
    credted             numeric(10, 2),
    receipt             numeric(10, 2),
    debts               numeric(10, 2),
    overpayment         numeric(10, 2),
    paid                numeric(10, 2),
    credted_gis         numeric(10, 2),
    receipt_gis         numeric(10, 2),
    debts_gis           numeric(10, 2),
    overpayment_gis     numeric(10, 2),
    paid_gis            numeric(10, 2)
);

alter table gis.rso_settlement
    owner to postgres;

