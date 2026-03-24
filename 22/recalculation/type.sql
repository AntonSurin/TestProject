create table recalculation.type
(
    id   smallint default nextval('recalculation.type_id_seq'::regclass) not null
        constraint pk_type_2
            primary key,
    name varchar(100)
);

alter table recalculation.type
    owner to postgres;

