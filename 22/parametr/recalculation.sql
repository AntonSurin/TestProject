create table parametr.recalculation
(
    id          integer default nextval('parametr.recalculation_id_seq'::regclass) not null
        constraint pk_re_calculation
            primary key,
    parametr_id integer                                                            not null
        constraint fk_re_calculation_list
            references parametr.list
            on update cascade,
    root_id     integer                                                            not null
        constraint fk_re_calculation_root
            references recalculation.root
            on update cascade,
    value       varchar(200),
    date_begin  date,
    date_end    date
);

alter table parametr.recalculation
    owner to postgres;

create index recalculation_ix_re_calculation_parametr_id
    on parametr.recalculation (parametr_id);

create index recalculation_ix_re_calculation_root_id
    on parametr.recalculation (root_id);

