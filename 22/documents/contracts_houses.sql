create table documents.contracts_houses
(
    house_id    integer not null
        constraint fk_doc_contr_houses_house_character_house_id
            references house.characteristic,
    contract_id integer not null
        constraint fk_doc_contr_houses_doc_contr_contr_id
            references documents.contract
            on delete cascade,
    constraint pk_documents_contracts_houses
        primary key (house_id, contract_id)
);

alter table documents.contracts_houses
    owner to postgres;

