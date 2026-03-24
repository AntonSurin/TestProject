create table gis.liv_flat_file
(
    id             integer default nextval('gis.liv_flat_file_id_seq'::regclass) not null
        constraint pk_liv_flat_file
            primary key,
    contract_id    integer
        constraint fk_liv_flat_file_liv_flat_contract
            references gis.liv_flat_contract,
    charter_id     integer
        constraint fk_liv_flat_file_liv_flat_charter
            references gis.liv_flat_charter,
    is_for_members boolean                                                       not null,
    name           varchar(200)                                                  not null,
    description    varchar(200),
    guid           uuid,
    hash           varchar(100)
);

alter table gis.liv_flat_file
    owner to postgres;

