create table eco.organization_work
(
    id                  integer default nextval('eco.organization_work_id_seq'::regclass) not null
        constraint pk_eco_organization_work
            primary key,
    parent_id           integer
        constraint fk_eco_organization_work_eco_organization_work_parent_id
            references eco.organization_work,
    work_group_id       integer
        constraint fk_eco_organization_work_eco_work_group_work_group_id
            references eco.work_group,
    dimension_unit_id   integer
        constraint fk_eco_organization_work_utility_unit_dimension_unit_id
            references utility.unit,
    sort_index          integer,
    name                varchar(500),
    is_once             boolean                                                           not null,
    code                varchar(50),
    guid                uuid,
    is_sum_amount       boolean default false                                             not null,
    dimension_unit_text varchar(50),
    is_arch             boolean,
    is_move_plan        boolean,
    external_id         uuid    default gen_random_uuid()                                 not null
);

alter table eco.organization_work
    owner to postgres;

