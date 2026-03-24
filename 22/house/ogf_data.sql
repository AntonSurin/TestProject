create table house.ogf_data
(
    id          integer default nextval('house.ogf_data_id_seq'::regclass) not null
        constraint pk_ogf_data
            primary key,
    house_id    integer                                                    not null
        constraint fk_ogf_data_characteristic
            references house.characteristic,
    is_common   boolean                                                    not null,
    code        varchar(50)                                                not null,
    value       varchar(300),
    is_from_gis boolean                                                    not null,
    type_value  integer                                                    not null
);

alter table house.ogf_data
    owner to postgres;

