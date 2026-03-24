create table eco.maintenance_work
(
    id                   integer default nextval('eco.maintenance_work_id_seq'::regclass) not null
        constraint pk_maintenance_work
            primary key,
    organization_work_id integer                                                          not null
        constraint fk_maintenance_work_org_work
            references eco.organization_work,
    maintenance_id       integer
        constraint fk_maintenance_work
            references eco.maintenance
            on delete cascade,
    sum                  numeric(9, 2),
    advance              numeric(9, 2),
    number_document      varchar(50),
    date_document        date,
    status               integer                                                          not null,
    provider_id          integer
        constraint fk_maintenance_work_provider
            references utility.provider
);

alter table eco.maintenance_work
    owner to postgres;

