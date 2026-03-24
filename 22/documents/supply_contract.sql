create table documents.supply_contract
(
    id                integer default nextval('documents.supply_contract_id_seq'::regclass) not null
        constraint pk_documents_supply_contract
            primary key,
    root_guid         uuid,
    guid              uuid,
    number            varchar(100),
    date_begin        timestamp(3),
    date_end          timestamp(3),
    status            varchar(20),
    is_offer          boolean,
    organization_guid uuid,
    date_create       timestamp(6)
);

alter table documents.supply_contract
    owner to postgres;

