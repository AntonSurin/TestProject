create table account.print_anotation
(
    id         integer default nextval('account.print_anotation_id_seq'::regclass) not null
        constraint pk_print_anotation
            primary key,
    account_id integer
        constraint fk_print_anotation_account
            references adress.account
            on update cascade on delete cascade,
    text       varchar(200)
);

alter table account.print_anotation
    owner to postgres;

create unique index print_anotation_ix_account_print_anotation
    on account.print_anotation (account_id);

