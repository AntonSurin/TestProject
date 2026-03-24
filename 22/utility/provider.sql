create table utility.provider
(
    id             integer default nextval('utility.provider_id_seq'::regclass) not null
        constraint pk_provider
            primary key,
    type_id        integer                                                      not null
        constraint fk_provider_type
            references organization.type
            on update cascade,
    name           varchar(150)                                                 not null,
    short_name     varchar(100)                                                 not null,
    inn            varchar(12)                                                  not null,
    kpp            varchar(9),
    ogrn           varchar(15),
    adress         varchar(250),
    actual_address varchar(250),
    phone          varchar(50),
    email          varchar(20),
    license        varchar(100),
    is_global      boolean,
    guid           uuid
);

alter table utility.provider
    owner to postgres;

