create table eco.reporting_period_list
(
    id           integer default nextval('eco.reporting_period_list_id_seq'::regclass) not null
        constraint pk_reporting_period_list
            primary key,
    year_plan_id integer                                                               not null
        constraint fk_reporting_period_list_year_plan
            references eco.year_plan
            on delete cascade,
    period_id    integer                                                               not null,
    guid         uuid
);

alter table eco.reporting_period_list
    owner to postgres;

create unique index reporting_period_list_ix_reporting_period_list
    on eco.reporting_period_list (year_plan_id, period_id);

