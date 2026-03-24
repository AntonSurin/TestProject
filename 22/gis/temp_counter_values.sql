create table gis.temp_counter_values
(
    counter_id   integer,
    counter_guid uuid,
    sublist_id   integer                                                             not null,
    date         date                                                                not null,
    value        numeric(13, 5)                                                      not null,
    house_id     integer                                                             not null,
    root_guid    uuid,
    number_t     integer,
    id           integer default nextval('gis.temp_counter_values_id_seq'::regclass) not null
        constraint pk_temp_counter_values
            primary key
);

alter table gis.temp_counter_values
    owner to postgres;

