create table eco.complite_work
(
    id                   integer default nextval('eco.complite_work_id_seq'::regclass) not null
        constraint pk_eco_complite_work
            primary key,
    act_of_complite_id   integer                                                       not null
        constraint fk_eco_complite_work_eco_act_of_complite_act_of_complite_id
            references eco.act_of_complite
            on delete cascade,
    organization_work_id integer                                                       not null
        constraint fk_eco_complite_work_eco_organization_work_id
            references eco.organization_work,
    month                integer                                                       not null,
    freq                 integer,
    amount               numeric(18, 3),
    price                numeric(18, 4),
    is_unplanned         boolean                                                       not null,
    is_unplanned_gis     boolean,
    code_work_gis        varchar(50),
    guid_work_gis        uuid,
    guid_work_plan_gis   uuid,
    freq_gis             integer,
    amount_gis           numeric(18, 3),
    price_gis            numeric(18, 4),
    total_cost_gis       numeric(18, 4),
    is_exist_gis         boolean,
    is_add_gis           boolean,
    freq_plan_gis        integer
);

alter table eco.complite_work
    owner to postgres;

