create sequence report.sublist_group_id_seq;

alter sequence report.sublist_group_id_seq owner to postgres;

alter sequence report.sublist_group_id_seq owned by report.sublist_group.id;

