create table report.ftp
(
    id             integer default nextval('report.ftp_id_seq'::regclass) not null
        constraint pk_ftp
            primary key,
    account_id     integer                                                not null,
    file_name      varchar(100)                                           not null,
    period_id      integer                                                not null,
    date           timestamp(3)                                           not null,
    report_type_id smallint                                               not null
        constraint fk_ftp_send_type
            references report.send_type,
    success        boolean                                                not null,
    error_text     varchar(150),
    connection_id  integer                                                not null
        constraint fk_ftp_connection
            references connection.list
);

alter table report.ftp
    owner to postgres;

