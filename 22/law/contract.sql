create table law.contract
(
    id         integer default nextval('law.contract_id_seq'::regclass) not null
        constraint pk_contract_1
            primary key,
    account_id integer                                                  not null
        constraint fk_contract_account
            references adress.account,
    date       date                                                     not null
);

alter table law.contract
    owner to postgres;

