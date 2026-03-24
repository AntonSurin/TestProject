create sequence benefit.formula_id_seq;

alter sequence benefit.formula_id_seq owner to postgres;

alter sequence benefit.formula_id_seq owned by benefit.formula.id;

