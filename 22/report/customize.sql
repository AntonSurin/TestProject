create table report.customize
(
    id                integer default nextval('report.customize_id_seq'::regclass) not null
        constraint pk_customize
            primary key,
    report_name       varchar(100)                                                 not null,
    report_stream     text                                                         not null,
    old_report_stream text
);

alter table report.customize
    owner to postgres;

