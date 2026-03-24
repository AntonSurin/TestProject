create sequence eco.work_qa_id_seq;

alter sequence eco.work_qa_id_seq owner to postgres;

alter sequence eco.work_qa_id_seq owned by eco.work_qa.id;

