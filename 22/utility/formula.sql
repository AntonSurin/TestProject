create table utility.formula
(
    id           integer default nextval('utility.formula_id_seq'::regclass) not null
        constraint pk_formula_1
            primary key,
    sublist_id   integer                                                     not null
        constraint fk_formula_sub_list
            references utility.sublist
            on delete cascade,
    formula_type smallint                                                    not null,
    formula      text                                                        not null,
    date_begin   date                                                        not null,
    date_end     date,
    is_origin    boolean                                                     not null
);

alter table utility.formula
    owner to postgres;

