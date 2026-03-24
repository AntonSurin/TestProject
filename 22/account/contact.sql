create table account.contact
(
    account_id integer       not null
        constraint pk_account_contact
            primary key
        constraint fk_contact_contact
            references adress.account
            on delete cascade,
    phone      varchar(1000) not null
);

alter table account.contact
    owner to postgres;

