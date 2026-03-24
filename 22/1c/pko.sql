create table "1c".pko
(
    id                 integer default nextval('"1c".pko_id_seq'::regclass) not null
        constraint pk_pko
            primary key,
    period_id          integer                                              not null
        constraint fk_pko_list
            references period.list
            on update cascade,
    house_id           integer                                              not null
        constraint fk_pko_house
            references adress.house
            on update cascade,
    sub_list_id        integer                                              not null
        constraint fk_pko_sub_list
            references utility.sublist
            on update cascade,
    organization_guid  uuid,
    organization_name  varchar(255),
    customers_guid     uuid,
    customers_name     varchar(255),
    contract_guid      uuid,
    contract_name      varchar(255),
    cash_guid          uuid,
    cash_name          varchar(255),
    cash_flow_guid     uuid,
    cash_flow_name     varchar(255),
    cash_customer_guid uuid,
    cash_customer_name varchar(255),
    debt_guid          uuid,
    debt_name          varchar(255),
    type_pko           varchar(100),
    nomenclature_guid  uuid,
    nomenclature       varchar(255),
    rs_guid            uuid,
    rs_name            varchar(255),
    is_active          boolean
);

alter table "1c".pko
    owner to postgres;

create index pko_idx_period_id
    on "1c".pko (period_id, house_id, sub_list_id) include (organization_guid, customers_guid, contract_guid, cash_guid, cash_flow_guid, cash_customer_guid, debt_guid, type_pko, rs_guid, is_active, customers_name, nomenclature_guid);

