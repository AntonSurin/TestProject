create table payment.info
(
    payment_id integer not null
        constraint pk_info_1
            primary key
        constraint fk_info_list
            references payment.list
            on delete cascade,
    comment    varchar(300)
);

alter table payment.info
    owner to postgres;

