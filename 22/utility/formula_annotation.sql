create table utility.formula_annotation
(
    id         integer default nextval('utility.formula_annotation_id_seq'::regclass) not null
        constraint pk_utility_formula_annotation
            primary key,
    formula_id integer                                                                not null
        constraint utility_formula_annotation_utility_formula
            references utility.formula,
    annotation varchar(500)
);

alter table utility.formula_annotation
    owner to postgres;

