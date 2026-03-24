create table eco.contract
(
    id               integer default nextval('eco.contract_id_seq'::regclass) not null
        constraint pk_contract_3
            primary key,
    name             varchar(100)                                             not null,
    number           varchar(50),
    sum              numeric(12, 2),
    date             date,
    date_begin       date                                                     not null,
    date_end         date,
    partner_id       integer                                                  not null
        constraint fk_contract_provider
            references utility.provider
            on delete cascade,
    contract_work_id integer                                                  not null
        constraint fk_contract_contract_work
            references eco.contract_work
            on delete cascade,
    advance          numeric(12, 2),
    work_begin       integer,
    work_end         integer,
    guid             uuid
);

alter table eco.contract
    owner to postgres;

