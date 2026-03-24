create table benefit.calculation
(
    id                integer default nextval('benefit.calculation_id_seq'::regclass) not null
        constraint pk__tmp_ms_x__3214ec07294cd0e2
            primary key,
    period_id         integer                                                         not null,
    house_id          integer                                                         not null,
    flat_id           integer                                                         not null,
    account_id        integer                                                         not null,
    sublist_id        integer                                                         not null,
    contragent_id     integer                                                         not null,
    benefit_id        integer                                                         not null,
    date_begin        date                                                            not null,
    date_end          date                                                            not null,
    days              smallint                                                        not null,
    lgot_volume       numeric(9, 5)                                                   not null,
    volume_result     numeric(9, 5),
    benefit_result    numeric(9, 2)                                                   not null,
    account_parent_id integer
);

alter table benefit.calculation
    owner to postgres;

