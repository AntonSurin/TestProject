create table utility.formula_result
(
    id         integer default nextval('utility.formula_result_id_seq'::regclass) not null
        constraint pk_formula_result
            primary key,
    period_id  integer                                                            not null,
    sublist_id integer                                                            not null
        constraint fk_formula_result_sublist
            references utility.sublist
            on delete cascade,
    type       smallint                                                           not null,
    formula    text                                                               not null
);

alter table utility.formula_result
    owner to postgres;

create index formula_result_idx_period
    on utility.formula_result (sublist_id, type, period_id) include (formula);

