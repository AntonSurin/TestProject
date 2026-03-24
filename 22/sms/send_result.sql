create table sms.send_result
(
    id              integer default nextval('sms.send_result_id_seq'::regclass) not null
        constraint pk_error
            primary key,
    sms_dispatch_id integer                                                     not null
        constraint fk_error_dispatch
            references sms.dispatch
            on delete cascade,
    phone           varchar(50),
    message         varchar(60),
    date            timestamp(6),
    count           integer
);

alter table sms.send_result
    owner to postgres;

