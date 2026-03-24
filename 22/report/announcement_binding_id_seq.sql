create sequence report.announcement_binding_id_seq;

alter sequence report.announcement_binding_id_seq owner to postgres;

alter sequence report.announcement_binding_id_seq owned by report.announcement_binding.id;

