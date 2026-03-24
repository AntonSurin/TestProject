create table payment.type
(
    id   smallint default nextval('payment.type_id_seq'::regclass) not null
        constraint pk_type_pay
            primary key,
    name varchar(50)
);

alter table payment.type
    owner to postgres;

