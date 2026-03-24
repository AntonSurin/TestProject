create table report.mail
(
    id           integer default nextval('report.mail_id_seq'::regclass) not null
        constraint pk_mail
            primary key,
    account_id   integer                                                 not null,
    email        varchar(150)                                            not null,
    period_id    integer                                                 not null,
    date         timestamp(3)                                            not null,
    send_type_id smallint                                                not null
        constraint fk_mail_send_type
            references report.send_type,
    status       boolean                                                 not null,
    error_text   varchar(150)
);

alter table report.mail
    owner to postgres;

