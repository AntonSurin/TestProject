create table parametr.account
(
    id          integer default nextval('parametr.account_id_seq'::regclass) not null
        constraint pk_p_account
            primary key,
    account_id  integer                                                      not null
        constraint fk_p_account_account
            references adress.account
            on update cascade on delete cascade,
    parametr_id integer                                                      not null
        constraint fk_p_account_pl_account
            references parametr.pl_account
            on update cascade on delete cascade,
    value       varchar(200),
    date_begin  date                                                         not null,
    date_end    date
);

alter table parametr.account
    owner to postgres;

create index account_idx_account_parametr
    on parametr.account (account_id asc, parametr_id asc, date_begin desc, date_end asc) include (value);

create index account_idx_date_end
    on parametr.account (date_end, parametr_id) include (account_id, value, date_begin);

create index account_idx_parametr_id
    on parametr.account (parametr_id) include (account_id, value, date_begin, date_end);

create index account_idx_parametr_id_account_id_value_db
    on parametr.account (parametr_id asc, date_begin desc) include (account_id, value);

create index account_idx_parametr_id_value
    on parametr.account (parametr_id, value) include (account_id, date_begin);

