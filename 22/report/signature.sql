create table report.signature
(
    id        integer default nextval('report.signature_id_seq'::regclass) not null
        constraint pk_report_signature
            primary key,
    name      varchar(50)                                                  not null,
    band_name varchar(50)                                                  not null,
    signature varchar(50)                                                  not null
);

alter table report.signature
    owner to postgres;

