create sequence report.customize_id_seq;

alter sequence report.customize_id_seq owner to postgres;

alter sequence report.customize_id_seq owned by report.customize.id;

