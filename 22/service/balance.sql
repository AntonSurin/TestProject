create table service.balance
(
    id              integer default nextval('service.balance_id_seq'::regclass) not null
        constraint pk_balance
            primary key,
    guid            uuid                                                        not null,
    name            varchar(50),
    contract_name   varchar(150),
    contract_number varchar(50),
    type            varchar(150),
    advance         numeric(9, 2),
    debt            numeric(9, 2),
    overdue         numeric(9, 2),
    overdue90       numeric(9, 2)
);

alter table service.balance
    owner to postgres;

