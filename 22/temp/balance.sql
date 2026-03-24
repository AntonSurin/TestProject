create table temp.balance
(
    id                integer default nextval('temp.balance_id_seq'::regclass) not null,
    house_id          integer                                                  not null,
    flat_id           integer                                                  not null,
    account_id        integer                                                  not null,
    period_id         integer                                                  not null,
    sub_list_id       integer                                                  not null,
    tarif             numeric(9, 2),
    normativ          numeric(9, 5),
    volume            numeric(11, 5),
    in_balance        numeric(9, 2)                                            not null,
    current_calculate numeric(9, 2)                                            not null,
    recalculate       numeric(9, 2)                                            not null,
    fine              numeric(9, 2),
    pay               numeric(9, 2)                                            not null,
    print             integer                                                  not null
);

alter table temp.balance
    owner to postgres;

