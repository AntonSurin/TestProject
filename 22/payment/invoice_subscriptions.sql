create table payment.invoice_subscriptions
(
    id            integer default nextval('payment.invoice_subscriptions_id_seq'::regclass) not null
        constraint pk_invoice_subscriptions
            primary key,
    account_id    integer                                                                   not null,
    updated_date  date                                                                      not null,
    is_disabled   boolean                                                                   not null,
    accepted_date timestamp(3),
    session_id    integer
);

alter table payment.invoice_subscriptions
    owner to postgres;

