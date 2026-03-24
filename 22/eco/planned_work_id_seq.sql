create sequence eco.planned_work_id_seq;

alter sequence eco.planned_work_id_seq owner to postgres;

alter sequence eco.planned_work_id_seq owned by eco.planned_work.id;

