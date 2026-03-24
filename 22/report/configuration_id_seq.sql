create sequence report.configuration_id_seq;

alter sequence report.configuration_id_seq owner to postgres;

alter sequence report.configuration_id_seq owned by report.configuration.id;

