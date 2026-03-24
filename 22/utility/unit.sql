create table utility.unit
(
    id          integer default nextval('utility.unit_id_seq'::regclass) not null
        constraint pk_unit
            primary key,
    name        varchar(50),
    description text,
    is_okei     boolean,
    code        varchar(50),
    external_id uuid    default gen_random_uuid()                        not null
);

alter table utility.unit
    owner to postgres;

