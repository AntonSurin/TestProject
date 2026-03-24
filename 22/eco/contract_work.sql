create table eco.contract_work
(
    id    integer default nextval('eco.contract_work_id_seq'::regclass) not null
        constraint pk_contract_work
            primary key,
    name  varchar(100)                                                  not null,
    value text
);

alter table eco.contract_work
    owner to postgres;

