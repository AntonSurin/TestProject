create table contragent.list
(
    id                   integer default nextval('contragent.list_id_seq'::regclass) not null
        constraint pk_list_11
            primary key,
    parent_id            integer
        constraint fk_list_list
            references contragent.list,
    integration_identity uuid    default gen_random_uuid()                           not null,
    contragent_type      smallint                                                    not null,
    type                 boolean                                                     not null,
    surname              varchar(255)                                                not null,
    name                 varchar(100),
    middlename           varchar(100),
    genitive_surname     varchar(255),
    genitive_name        varchar(100),
    genitive_middlename  varchar(100),
    full_name            varchar(457),
    short_name           varchar(260),
    sex                  smallint,
    snils                varchar(50),
    inn                  varchar(12),
    kpp                  varchar(9),
    ogrn                 varchar(15),
    oktmo                varchar(11),
    guid                 uuid,
    dative_surname       varchar(255),
    dative_name          varchar(100),
    dative_middle_name   varchar(100),
    joining_date         date
);

alter table contragent.list
    owner to postgres;

create index list_idx_full_name
    on contragent.list (full_name);

