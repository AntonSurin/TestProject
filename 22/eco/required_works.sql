create table eco.required_works
(
    id                   integer default nextval('eco.required_works_id_seq'::regclass) not null
        constraint pk_eco_required_work
            primary key,
    organization_work_id integer                                                        not null
        constraint fk_eco_required_work_eco_org_work_org_work_id
            references eco.organization_work,
    guid                 uuid                                                           not null,
    code                 varchar(50)
);

alter table eco.required_works
    owner to postgres;

