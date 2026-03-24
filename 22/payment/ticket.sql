create table payment.ticket
(
    id         integer default nextval('payment.ticket_id_seq'::regclass) not null
        constraint pk_check_rep
            primary key,
    period_id  integer
        constraint fk_ticket_list
            references period.list
            on update cascade,
    account_id integer,
    sum        numeric(13, 2)
);

alter table payment.ticket
    owner to postgres;

