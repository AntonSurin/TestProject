create sequence eco.organization_work_id_seq;

alter sequence eco.organization_work_id_seq owner to postgres;

alter sequence eco.organization_work_id_seq owned by eco.organization_work.id;

