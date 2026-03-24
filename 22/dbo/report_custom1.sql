create table dbo.report_custom1
(
    id                integer      not null,
    report_name       varchar(100) not null,
    report_stream     text         not null,
    old_report_stream text
);

alter table dbo.report_custom1
    owner to postgres;

