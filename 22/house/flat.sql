create table house.flat
(
    flat_id              integer      not null
        constraint pk_house_flat
            primary key,
    flat_book_id         integer      not null,
    house_id             integer      not null
        constraint fk_house_flat_house_characteristic_house_id
            references house.characteristic
            on delete cascade,
    flat_guid            uuid,
    unique_number        varchar(100),
    number               varchar(255),
    is_odn               boolean,
    area                 numeric(18, 2),
    gross_area           numeric(18, 2),
    floor                integer,
    cadastral_number     varchar(40),
    access_number        varchar(5),
    feature_room_id      integer
        constraint fk_house_flat_gis_book_feature_room_id
            references gis.book,
    is_residential       boolean      not null,
    termination_date     timestamp(3),
    modification_date    timestamp(3) not null,
    cadaster_flat_name   varchar(255),
    area_gis             numeric(18, 2),
    gross_area_gis       numeric(18, 2),
    num_resident_gis     integer,
    num_rooms_gis        integer,
    cadastral_number_gis varchar(255),
    number_gis           varchar(255),
    access_number_gis    varchar(20)
);

alter table house.flat
    owner to postgres;

create index flat_ix_feature_room_id
    on house.flat (feature_room_id);

create index flat_ix_house_id
    on house.flat (house_id);

