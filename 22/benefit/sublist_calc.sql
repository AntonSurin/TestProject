create table benefit.sublist_calc
(
    id         integer default nextval('benefit.sublist_calc_id_seq'::regclass) not null
        constraint pk_norm_formula
            primary key,
    benefit_id integer,
    sublist_id integer                                                          not null,
    type       integer,
    formula_id integer
);

alter table benefit.sublist_calc
    owner to postgres;

