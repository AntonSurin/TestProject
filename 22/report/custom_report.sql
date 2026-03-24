create table report.custom_report
(
    id          integer default nextval('report.custom_report_id_seq'::regclass) not null
        constraint pk_custom_report
            primary key,
    name        varchar(50),
    parameters  varchar(100),
    value       text,
    layout      text,
    is_band     boolean default false                                            not null,
    export_type integer
);

alter table report.custom_report
    owner to postgres;

