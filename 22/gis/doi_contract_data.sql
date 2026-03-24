create table gis.doi_contract_data
(
    id                          integer default nextval('gis.doi_contract_data_id_seq'::regclass) not null
        constraint pk_doi_contract_data
            primary key,
    house_id                    integer                                                           not null
        constraint fk_doi_contract_data_characteristic
            references house.characteristic,
    is_org                      boolean                                                           not null,
    other_side_person_id        integer
        constraint fk_doi_contract_data_doi_person
            references gis.doi_person,
    other_side_org_id           integer
        constraint fk_doi_contract_data_doi_org_data
            references gis.doi_org_data,
    contract_number             varchar(50),
    date                        timestamp(6),
    start_date                  timestamp(6),
    end_date                    timestamp(6),
    contract_object             varchar(2000),
    comments                    varchar(300),
    payment                     numeric(10, 2),
    money_spent_direction       varchar(200),
    contract_guid               uuid,
    status_contract_gis         varchar(15),
    contract_vertion_guid       uuid,
    status_vertion_gis          varchar(15),
    payment_interval_type_other varchar(200),
    from_interval_date_num      integer,
    from_interval_last_day      boolean,
    from_interval_is_next_month boolean,
    to_interval_date_num        integer,
    to_interval_last_day        boolean,
    to_interval_is_next_month   boolean,
    date_update_gis             timestamp(3),
    is_gratuitous_basis         boolean,
    contract_arcus_id           integer
        constraint fk_doi_contract_data_doi_contract_arcus
            references gis.doi_contract_arcus
);

alter table gis.doi_contract_data
    owner to postgres;

