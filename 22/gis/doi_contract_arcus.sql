create table gis.doi_contract_arcus
(
    id                          integer default nextval('gis.doi_contract_arcus_id_seq'::regclass) not null
        constraint pk_doi_contract_arcus
            primary key,
    start_date                  timestamp(6),
    end_date                    timestamp(6),
    contract_object             varchar(2000),
    comments                    varchar(300),
    payment                     numeric(10, 2),
    money_spent_direction       varchar(200),
    payment_interval_type_other varchar(200),
    from_interval_date_num      integer,
    from_interval_last_day      boolean,
    from_interval_is_next_month boolean,
    to_interval_date_num        integer,
    to_interval_last_day        boolean,
    to_interval_is_next_month   boolean
);

alter table gis.doi_contract_arcus
    owner to postgres;

