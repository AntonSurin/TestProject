create sequence eco.act_qa_id_seq;

alter sequence eco.act_qa_id_seq owner to postgres;

alter sequence eco.act_qa_id_seq owned by eco.act_qa.id;

