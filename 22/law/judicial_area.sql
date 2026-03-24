create table law.judicial_area
(
    id     integer default nextval('law.judicial_area_id_seq'::regclass) not null
        constraint pk_judicial_area
            primary key,
    number varchar(10)                                                   not null,
    adress varchar(200)                                                  not null
);

alter table law.judicial_area
    owner to postgres;

