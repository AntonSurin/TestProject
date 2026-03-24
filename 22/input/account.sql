create table input.account
(
    id         integer default nextval('input.account_id_seq'::regclass) not null
        constraint pk_account_1
            primary key,
    input_id   integer                                                   not null
        constraint fk_account_list
            references input.list
            on update cascade on delete cascade,
    house_id   integer                                                   not null,
    account_id integer                                                   not null,
    sublist_id integer                                                   not null
);

alter table input.account
    owner to postgres;

create unique index account_ix_input_account
    on input.account (input_id, account_id, sublist_id);

create index account_non_clustered_index_20160413_154345
    on input.account (account_id, sublist_id, input_id) include (id);

