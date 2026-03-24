create sequence eco.reporting_period_list_id_seq;

alter sequence eco.reporting_period_list_id_seq owner to postgres;

alter sequence eco.reporting_period_list_id_seq owned by eco.reporting_period_list.id;

