create table documents.contract
(
    id                           integer default nextval('documents.contract_id_seq'::regclass) not null
        constraint pk_documents_contract
            primary key,
    contract_guid                uuid,
    contract_base_id             integer
        constraint fk_documents_contract_gis_book_contract_base_id
            references gis.book
            on delete cascade,
    number                       varchar(255),
    date_create                  timestamp(3)                                                   not null,
    date_begin                   timestamp(3)                                                   not null,
    date_end                     timestamp(3),
    contract_status              varchar(20),
    contract_state               varchar(20),
    is_license_request           boolean                                                        not null,
    name                         varchar(100),
    description                  varchar(500),
    other_party_contract         integer                                                        not null,
    version_guid                 uuid,
    contract_object_version_guid uuid
);

alter table documents.contract
    owner to postgres;

create index contract_ix_contract_base_id
    on documents.contract (contract_base_id);

