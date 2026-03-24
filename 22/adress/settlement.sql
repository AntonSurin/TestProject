create table adress.settlement
(
    id                  integer default nextval('adress.settlement_id_seq'::regclass) not null
        constraint pk_settlement
            primary key,
    district_id         integer                                                       not null
        constraint fk_settlement_district
            references adress.district,
    name                varchar(100)                                                  not null,
    type_id             integer
        constraint fk_settlement_settlement_type
            references adress.settlement_type
            on delete cascade,
    address_parser_guid uuid
);

alter table adress.settlement
    owner to postgres;

create index settlement_ix_settlement_district_id
    on adress.settlement (district_id);

