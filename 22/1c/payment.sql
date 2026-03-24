create table "1c".payment
(
    id             integer default nextval('"1c".payment_id_seq'::regclass) not null
        constraint pk_payment
            primary key,
    payment_id     integer                                                  not null
        constraint fk_payment_list
            references payment.list
            on delete cascade,
    payment_guid   uuid,
    customers_guid uuid
);

alter table "1c".payment
    owner to postgres;

create index payment_idx_payment_id
    on "1c".payment (payment_id, customers_guid, payment_guid);

