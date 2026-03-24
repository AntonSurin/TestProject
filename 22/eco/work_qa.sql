create table eco.work_qa
(
    id                   integer default nextval('eco.work_qa_id_seq'::regclass) not null
        constraint pk_work_qa
            primary key,
    quality_id           integer                                                 not null
        constraint fk_work_qa_quality_assessment
            references eco.quality_assessment,
    organization_work_id integer                                                 not null
        constraint fk_work_qa_organization_work
            references eco.organization_work,
    act_quality_id       integer
        constraint fk_work_qa_act_qa
            references eco.act_qa,
    date_update          timestamp(3),
    status_gis           integer                                                 not null,
    work_guid_gis        uuid                                                    not null,
    work_code_gis        varchar(50)                                             not null,
    work_group_guid_gis  uuid                                                    not null,
    work_group_code_gis  varchar(50)                                             not null
);

alter table eco.work_qa
    owner to postgres;

