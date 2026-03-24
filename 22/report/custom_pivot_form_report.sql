create table report.custom_pivot_form_report
(
    id         integer default nextval('report.custom_pivot_form_report_id_seq'::regclass) not null
        constraint pk_custom_pivot_form_report
            primary key,
    name       varchar(100),
    parameters varchar(100),
    value      text,
    layout     text
);

alter table report.custom_pivot_form_report
    owner to postgres;

