create sequence eco.approved_work_id_seq;

alter sequence eco.approved_work_id_seq owner to postgres;

alter sequence eco.approved_work_id_seq owned by eco.approved_work.id;

