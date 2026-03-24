create table payment.old_upload_info
(
    id            integer        default nextval('payment.old_upload_info_id_seq'::regclass) not null
        constraint pk_old_upload
            primary key,
    upload_number integer                                                                    not null,
    employee_id   integer,
    date          timestamp(3)   default now()                                               not null,
    session_id    integer,
    checks_count  integer        default 0                                                   not null,
    total_sum     numeric(38, 5) default 0.0                                                 not null
);

alter table payment.old_upload_info
    owner to postgres;

