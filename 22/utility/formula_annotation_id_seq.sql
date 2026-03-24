create sequence utility.formula_annotation_id_seq;

alter sequence utility.formula_annotation_id_seq owner to postgres;

alter sequence utility.formula_annotation_id_seq owned by utility.formula_annotation.id;

