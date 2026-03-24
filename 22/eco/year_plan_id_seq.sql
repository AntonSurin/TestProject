create sequence eco.year_plan_id_seq;

alter sequence eco.year_plan_id_seq owner to postgres;

alter sequence eco.year_plan_id_seq owned by eco.year_plan.id;

