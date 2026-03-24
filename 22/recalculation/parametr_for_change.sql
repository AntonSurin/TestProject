create table recalculation.parametr_for_change
(
    id          integer default nextval('recalculation.parametr_for_change_id_seq'::regclass) not null
        constraint pk_parametr_for_change
            primary key,
    house_id    integer,
    flat_id     integer,
    account_id  integer
        constraint fk_parametr_for_change_account
            references adress.account
            on update cascade,
    parametr_id integer                                                                       not null
        constraint fk_parametr_for_change_list
            references parametr.list
            on update cascade,
    short_name  varchar(50),
    value       varchar(50),
    date_begin  date,
    date_end    date
);

alter table recalculation.parametr_for_change
    owner to postgres;

create index parametr_for_change_idx_dates
    on recalculation.parametr_for_change (account_id, date_begin, date_end);

