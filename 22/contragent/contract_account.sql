create table contragent.contract_account
(
    id          integer default nextval('contragent.contract_account_id_seq'::regclass) not null
        constraint pk_contract_account
            primary key,
    account_id  integer                                                                 not null
        constraint fk_contract_account_account
            references adress.account
            on delete cascade,
    contract_id integer                                                                 not null
        constraint fk_contract_account_contract
            references contragent.contract
            on delete cascade,
    date_begin  date                                                                    not null,
    date_end    date
);

alter table contragent.contract_account
    owner to postgres;

