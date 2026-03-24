create table partner.bank
(
    id          integer default nextval('partner.bank_id_seq'::regclass) not null
        constraint pk_bank
            primary key,
    partner_id  integer                                                  not null
        constraint fk_bank_provider
            references utility.provider
            on delete cascade,
    bank_name   varchar(100),
    bank_adress varchar(200),
    rs          varchar(20),
    ks          varchar(20),
    bik         varchar(9)
);

alter table partner.bank
    owner to postgres;

