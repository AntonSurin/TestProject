create table adress.house_kind
(
    id         smallint default nextval('adress.house_kind_id_seq'::regclass) not null
        constraint pk_sprav_vid_house
            primary key,
    name       varchar(30)                                                    not null,
    short_name varchar(20)                                                    not null
);

alter table adress.house_kind
    owner to postgres;

