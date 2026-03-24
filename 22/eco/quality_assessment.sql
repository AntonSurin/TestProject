create table eco.quality_assessment
(
    id                 integer default nextval('eco.quality_assessment_id_seq'::regclass) not null
        constraint pk_quality_assessment
            primary key,
    year_plan_id       integer                                                            not null
        constraint fk_eco_quality_assessment_year_plan
            references eco.year_plan,
    report_period_guid uuid,
    period_id          integer                                                            not null
        constraint fk_eco_quality_assessment_list
            references period.list,
    date_update        timestamp(3),
    status_gis         integer                                                            not null,
    is_works_from_act  boolean
);

alter table eco.quality_assessment
    owner to postgres;

