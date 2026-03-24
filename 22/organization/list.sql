create table organization.list
(
    id                 integer  default nextval('organization.list_id_seq'::regclass) not null
        constraint pk_organization
            primary key,
    name               varchar(200)                                                   not null,
    short_name         varchar(100),
    adress_legal       integer
        constraint fk_organization_adress_legal
            references organization.adress,
    adress_real        integer
        constraint fk_organization_real
            references organization.adress,
    inn                varchar(12)                                                    not null,
    ogrn               varchar(15),
    kpp                varchar(9),
    okpo               varchar(10),
    oktmo              varchar(11),
    calc_fine          boolean  default false                                         not null,
    type_id            integer
        constraint fk_organization_ownership
            references organization.type,
    is_owner           boolean  default false                                         not null,
    phone              varchar(200),
    web                varchar(200),
    email              varchar(200),
    code               varchar(3),
    splitting_rules    integer  default 3                                             not null,
    avance_rules       integer  default 0                                             not null,
    certificate        varchar(50),
    org_ppa            uuid,
    org_guid           uuid,
    tax_type           smallint default 4                                             not null,
    service_guid       uuid     default gen_random_uuid()                             not null,
    override_advance   text,
    counter_day_from   smallint default 1                                             not null,
    counter_day_to     smallint default 31                                            not null,
    paying_agent_phone varchar(20),
    domyland_id        varchar(50)
);

alter table organization.list
    owner to postgres;

create unique index list_k_organization
    on organization.list (id);

