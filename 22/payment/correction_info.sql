create table payment.correction_info
(
    id              integer default nextval('payment.correction_info_id_seq'::regclass) not null
        constraint pk_payment_correction_info
            primary key,
    payment_id      integer                                                             not null
        constraint fk_correction_info_to_payment
            references payment.list
            on delete cascade,
    type            smallint                                                            not null,
    document_name   varchar(255)                                                        not null,
    document_date   date                                                                not null,
    document_number varchar(32)                                                         not null
);

alter table payment.correction_info
    owner to postgres;

create index correction_info_idx_payment_correction_info_payment_id
    on payment.correction_info (payment_id) include (id, type, document_name, document_date, document_number);

