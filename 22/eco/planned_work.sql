create table eco.planned_work
(
    id               integer default nextval('eco.planned_work_id_seq'::regclass) not null
        constraint pk_eco_planned_work
            primary key,
    year_plan_id     integer
        constraint fk_eco_planned_work_year_plan_eco_year_plan
            references eco.year_plan
            on delete cascade,
    approved_work_id integer                                                      not null,
    month            integer                                                      not null,
    freq             integer,
    year             integer,
    freq_gis         integer
);

alter table eco.planned_work
    owner to postgres;

