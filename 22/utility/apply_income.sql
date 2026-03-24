create table utility.apply_income
(
    id              integer default nextval('utility.apply_income_id_seq'::regclass) not null
        constraint pk_apply_income
            primary key,
    sublist_id      integer                                                          not null
        constraint fk_apply_income_sublist
            references utility.sublist
            on delete cascade,
    start_period_id integer                                                          not null,
    end_period_id   integer,
    apply_income    boolean                                                          not null
);

alter table utility.apply_income
    owner to postgres;

