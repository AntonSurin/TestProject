create sequence eco.required_works_id_seq;

alter sequence eco.required_works_id_seq owner to postgres;

alter sequence eco.required_works_id_seq owned by eco.required_works.id;

