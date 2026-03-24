create table benefit.formula
(
    id            integer default nextval('benefit.formula_id_seq'::regclass) not null,
    formula       text,
    formula_tarif text
);

alter table benefit.formula
    owner to postgres;

