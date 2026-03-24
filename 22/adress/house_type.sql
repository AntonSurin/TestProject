create table adress.house_type
(
    id         smallint default nextval('adress.house_type_id_seq'::regclass) not null
        constraint pk_sprav_type_house
            primary key,
    name       varchar(30)                                                    not null,
    short_name varchar(20)                                                    not null
);

alter table adress.house_type
    owner to postgres;

