create table calculation.account_sublist_arch
(
    id                integer default nextval('calculation.account_sublist_arch_id_seq'::regclass) not null
        constraint pk_account_sublist_arch
            primary key,
    period_id         integer                                                                      not null,
    house_id          integer,
    account_id        integer                                                                      not null
        constraint fk_account_sublist_arch_account
            references adress.account
            on delete cascade,
    account_parent_id integer                                                                      not null,
    sublist_id        integer                                                                      not null,
    value             boolean                                                                      not null,
    date              date
);

alter table calculation.account_sublist_arch
    owner to postgres;

create index account_sublist_arch_idx_period_id
    on calculation.account_sublist_arch (period_id) include (account_id, account_parent_id, sublist_id, value);

create index account_sublist_arch_idx_period_id_account_parent_id
    on calculation.account_sublist_arch (period_id, account_parent_id) include (account_id, sublist_id, value);

