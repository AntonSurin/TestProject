create table gis.tko_contract
(
    id              integer default nextval('gis.tko_contract_id_seq'::regclass) not null
        constraint pk_tko_contract
            primary key,
    guid            uuid                                                         not null,
    date            timestamp(3),
    number_contract varchar(150),
    org_name        varchar(200)
);

alter table gis.tko_contract
    owner to postgres;

