create table payment.advance
(
    id         integer        default nextval('payment.advance_id_seq'::regclass) not null
        constraint pk_advance_account
            primary key,
    account_id integer
        constraint fk_advance_account
            references adress.account
            on update cascade,
    date       date,
    sum        numeric(13, 2) default 0                                           not null
);

alter table payment.advance
    owner to postgres;

