create table documents.supply_contract_sublist
(
    id                      integer default nextval('documents.supply_contract_sublist_id_seq'::regclass) not null
        constraint pk_supply_contract_sublist
            primary key,
    supply_contract_id      integer                                                                       not null
        constraint fk_supply_contract_sublist_supply_contract
            references documents.supply_contract
            on delete cascade,
    sublist_guid            uuid                                                                          not null,
    sublist_code            varchar(50)                                                                   not null,
    municipal_resource_guid uuid                                                                          not null,
    municipal_resource_code varchar(50)                                                                   not null,
    start_date              date                                                                          not null,
    end_date                date
);

alter table documents.supply_contract_sublist
    owner to postgres;

