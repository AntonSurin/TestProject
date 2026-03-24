create table gis.electric_counter
(
    id integer default nextval('gis.electric_counter_id_seq'::regclass) not null
        constraint pk_electrity_counter
            primary key,
    t1 integer                                                          not null,
    t2 integer                                                          not null,
    t3 integer
);

alter table gis.electric_counter
    owner to postgres;

