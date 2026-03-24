create sequence utility.formula_result_id_seq;

alter sequence utility.formula_result_id_seq owner to postgres;

alter sequence utility.formula_result_id_seq owned by utility.formula_result.id;

