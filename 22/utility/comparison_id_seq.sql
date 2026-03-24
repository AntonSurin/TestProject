create sequence utility.comparison_id_seq;

alter sequence utility.comparison_id_seq owner to postgres;

alter sequence utility.comparison_id_seq owned by utility.comparison.id;

