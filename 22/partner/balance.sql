create table partner.balance
(
    id          integer        default nextval('partner.balance_id_seq'::regclass) not null
        constraint pk_balance_1
            primary key,
    period_id   integer                                                            not null,
    provider_id integer                                                            not null,
    document_id integer                                                            not null,
    house_id    integer                                                            not null,
    in_balance  numeric(15, 2) default 0.0                                         not null,
    calculate   numeric(15, 2) default 0.0                                         not null,
    pay         numeric(15, 2) default 0.0                                         not null
);

alter table partner.balance
    owner to postgres;

