create table payment.temp_payment_from_1c
(
    id           integer default nextval('payment.temp_payment_from1c_id_seq'::regclass) not null
        constraint pk_temp_payment_from1c
            primary key,
    account_name varchar(20)                                                             not null,
    date         date                                                                    not null,
    pay_sum      numeric(9, 2)                                                           not null,
    inn          varchar(20)
);

alter table payment.temp_payment_from_1c
    owner to postgres;

