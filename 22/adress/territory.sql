create table adress.territory
(
    id          integer default nextval('adress.territory_id_seq'::regclass) not null
        constraint pk_territory
            primary key,
    region_id   integer                                                      not null
        constraint fk_territory_region
            references adress.region,
    name        varchar(200),
    oktmo       varchar(11)                                                  not null,
    month_begin smallint,
    month_end   smallint
);

alter table adress.territory
    owner to postgres;

