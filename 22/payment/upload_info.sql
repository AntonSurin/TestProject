create table payment.upload_info
(
    id                integer        default nextval('payment.upload_info_id_seq'::regclass) not null
        constraint pk_upload
            primary key,
    employee_id       integer,
    date              timestamp(3)   default now()                                           not null,
    session_id        integer,
    checks_count      integer        default 0                                               not null,
    total_sum         numeric(38, 5) default 0.0                                             not null,
    upload_number_old integer
);

alter table payment.upload_info
    owner to postgres;

