create table eco.work_group
(
    id          integer default nextval('eco.work_group_id_seq'::regclass) not null
        constraint pk_eco_work_group
            primary key,
    name        text,
    code        text,
    guid        uuid                                                       not null,
    external_id uuid    default gen_random_uuid()                          not null
);

alter table eco.work_group
    owner to postgres;

