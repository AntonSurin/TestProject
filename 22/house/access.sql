create table house.access
(
    id                integer default nextval('house.access_id_seq'::regclass) not null
        constraint pk_house_access
            primary key,
    access_guid       uuid,
    house_id          integer                                                  not null
        constraint fk_house_access_house_characteristic_house_id
            references house.characteristic
            on delete cascade,
    number            varchar(20)                                              not null,
    floors            integer                                                  not null,
    creation_year     integer,
    modification_date timestamp(3)                                             not null
);

alter table house.access
    owner to postgres;

create index access_ix_house_id
    on house.access (house_id);

