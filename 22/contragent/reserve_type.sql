create table contragent.reserve_type
(
    id   smallint default nextval('contragent.reserve_type_id_seq'::regclass) not null
        constraint pk_reserve_type
            primary key,
    name varchar(15)
);

alter table contragent.reserve_type
    owner to postgres;

