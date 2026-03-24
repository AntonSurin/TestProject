create table documents.supply_contract_houses
(
    house_id    integer not null
        constraint fk_supply_contr_houses_house_characteristic_house_id
            references house.characteristic,
    contract_id integer not null
        constraint fk_supply_contr_houses_doc_supply_contr_contr_id
            references documents.supply_contract
            on delete cascade,
    constraint pk_supply_contracts_houses
        primary key (house_id, contract_id)
);

alter table documents.supply_contract_houses
    owner to postgres;

