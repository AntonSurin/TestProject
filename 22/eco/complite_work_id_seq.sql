create sequence eco.complite_work_id_seq;

alter sequence eco.complite_work_id_seq owner to postgres;

alter sequence eco.complite_work_id_seq owned by eco.complite_work.id;

