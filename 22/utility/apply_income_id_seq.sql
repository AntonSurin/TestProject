create sequence utility.apply_income_id_seq;

alter sequence utility.apply_income_id_seq owner to postgres;

alter sequence utility.apply_income_id_seq owned by utility.apply_income.id;

