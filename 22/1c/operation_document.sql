create table "1c".operation_document
(
    id         integer default nextval('"1c".operation_document_id_seq'::regclass) not null,
    payment_id integer                                                             not null
        constraint fk_1c_operation_document_payment_list
            references payment.list
            on delete cascade,
    key        uuid                                                                not null,
    number     varchar(50)                                                         not null,
    date       date                                                                not null,
    sum        numeric(9, 2)                                                       not null
);

alter table "1c".operation_document
    owner to postgres;

