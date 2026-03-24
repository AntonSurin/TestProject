create table eco.approved_work
(
    id                   integer default nextval('eco.approved_work_id_seq'::regclass) not null
        constraint pk_eco_approved_work
            primary key,
    organization_work_id integer
        constraint fk_eco_approved_work_eco_org_work_org_work_id
            references eco.organization_work,
    year_plan_id         integer
        constraint fk_eco_approved_work_eco_year_plan_year_plan_id
            references eco.year_plan
            on delete cascade,
    year                 integer,
    index                integer,
    amount               numeric(18, 3),
    price                numeric(18, 4),
    freq                 integer,
    excluded             boolean,
    work_list_item_guid  uuid,
    working_plan_guid    uuid,
    work_guid_gis        uuid,
    amount_gis           numeric(18, 3),
    price_gis            numeric(18, 4),
    freq_gis             integer,
    total_cost_gis       numeric(18, 2),
    is_from_gis          boolean,
    is_create_arkus      boolean
);

alter table eco.approved_work
    owner to postgres;

