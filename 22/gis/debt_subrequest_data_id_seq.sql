create sequence gis.debt_subrequest_data_id_seq;

alter sequence gis.debt_subrequest_data_id_seq owner to postgres;

alter sequence gis.debt_subrequest_data_id_seq owned by gis.debt_subrequest_data.id;

