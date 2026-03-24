create sequence eco.maintenance_work_id_seq;

alter sequence eco.maintenance_work_id_seq owner to postgres;

alter sequence eco.maintenance_work_id_seq owned by eco.maintenance_work.id;

