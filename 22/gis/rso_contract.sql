create table gis.rso_contract
(
    id                 integer default nextval('gis.rso_contract_id_seq'::regclass) not null
        constraint pk_rso_contract
            primary key,
    settlement_guid    uuid                                                         not null,
    contract_guid      uuid,
    other_side_org_id  integer
        constraint fk_rso_contract_doi_org_data
            references gis.doi_org_data,
    doc_num            varchar(100),
    date               timestamp(3),
    status_gis         integer                                                      not null,
    doc_num_gis        varchar(100),
    date_gis           timestamp(3),
    org_gis_guid       uuid,
    supply_contract_id integer
        constraint fk_rso_contract_supply_contract
            references documents.supply_contract,
    is_rso             boolean,
    tko_contract_id    integer
        constraint fk_rso_contract_tko_contract
            references gis.tko_contract
);

alter table gis.rso_contract
    owner to postgres;

