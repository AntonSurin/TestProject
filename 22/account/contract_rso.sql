create table account.contract_rso
(
    id              integer default nextval('account.contract_rso_id_seq'::regclass) not null
        constraint pk__contract__3214ec2782366741
            primary key,
    account_id      integer                                                          not null,
    provider_id     integer                                                          not null,
    contragent_id   integer,
    contract_number varchar(50),
    date_begin      date                                                             not null,
    date_end        date,
    comment         varchar(100)
);

alter table account.contract_rso
    owner to postgres;

