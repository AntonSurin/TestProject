create sequence parametr.formula_formula_id_seq;

alter sequence parametr.formula_formula_id_seq owner to postgres;

alter sequence parametr.formula_formula_id_seq owned by parametr.formula.formula_id;

