create table organization.counting
(
    id             integer default nextval('organization.counting_id_seq'::regclass) not null
        constraint pk_counting_id
            primary key,
    list_id        integer                                                           not null
        constraint fk_counting_organization
            references organization.list,
    bank_name      varchar(100)                                                      not null,
    rs             varchar(20)                                                       not null,
    ks             varchar(20)                                                       not null,
    bik            varchar(9)                                                        not null,
    kbk            varchar(20),
    payment_reason varchar(100),
    bank_adress    varchar(50),
    default_rs     boolean default false                                             not null,
    service_name   varchar(50),
    is_archive     boolean default false                                             not null,
    domyland_id    varchar(50)
);

alter table organization.counting
    owner to postgres;

create index counting_idx_counting
    on organization.counting (list_id) include (bank_name, rs, ks, bik, bank_adress);

