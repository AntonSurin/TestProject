create table recalculation.account_sublist
(
    id                integer default nextval('recalculation.account_sublist_id_seq'::regclass) not null
        constraint pk_account_sub_list
            primary key,
    root_id           integer                                                                   not null,
    period_id         integer                                                                   not null,
    account_id        integer                                                                   not null
        constraint fk_account_sub_list_account
            references adress.account
            on delete cascade,
    account_parent_id integer                                                                   not null,
    sublist_id        integer                                                                   not null,
    date_begin        date                                                                      not null,
    date_end          date                                                                      not null,
    value             boolean                                                                   not null
);

alter table recalculation.account_sublist
    owner to postgres;

