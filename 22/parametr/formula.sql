create table parametr.formula
(
    formula_id  integer default nextval('parametr.formula_formula_id_seq'::regclass) not null
        constraint pk_formula
            primary key,
    parametr_id integer                                                              not null
        constraint fk_formula_list
            references parametr.list
            on update cascade,
    tag_id      integer                                                              not null
        constraint fk_formula_tag
            references calculation.tag
            on update cascade,
    formula     text                                                                 not null,
    date_begin  date                                                                 not null,
    date_end    date,
    sublist_id  integer
);

alter table parametr.formula
    owner to postgres;

