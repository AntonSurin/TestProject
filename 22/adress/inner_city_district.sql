create table adress.inner_city_district
(
    id   integer default nextval('adress.inner_city_district_id_seq'::regclass) not null
        constraint pk_adress_inner_city_district
            primary key,
    name varchar(100)                                                           not null
);

alter table adress.inner_city_district
    owner to postgres;

