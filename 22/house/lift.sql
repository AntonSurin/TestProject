create table house.lift
(
    id               integer default nextval('house.lift_id_seq'::regclass) not null
        constraint pk_lift
            primary key,
    access_id        integer
        constraint fk_lift_access
            references house.access,
    house_id         integer                                                not null
        constraint fk_lift_characteristic
            references house.characteristic,
    factory_num      varchar(100),
    inventory_num    varchar(100),
    is_use           varchar(20),
    capacity         integer,
    sum              numeric(10, 2),
    type_id          smallint,
    number_of_stop   integer,
    operating_limit  integer,
    year_begin       integer,
    year_last_reapir integer,
    hp               numeric(5, 2),
    guid             uuid
);

alter table house.lift
    owner to postgres;

