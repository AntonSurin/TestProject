create table report.send_type
(
    id     smallint default nextval('report.send_type_id_seq'::regclass) not null
        constraint pk_send_type
            primary key,
    name   varchar(100)                                                  not null,
    header varchar(100),
    body   varchar(2000)
);

alter table report.send_type
    owner to postgres;

