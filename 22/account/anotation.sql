create table account.anotation
(
    id         integer default nextval('account.anotation_id_seq'::regclass) not null
        constraint pk_anotation
            primary key,
    account_id integer                                                       not null
        constraint fk_anotation_anotation
            references adress.account
            on update cascade,
    text       varchar(8000)                                                 not null
);

alter table account.anotation
    owner to postgres;

create unique index anotation_ix_account_anotation
    on account.anotation (account_id);

