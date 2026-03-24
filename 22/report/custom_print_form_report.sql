create table report.custom_print_form_report
(
    id         integer  default nextval('report.custom_print_form_report_id_seq'::regclass) not null
        constraint pk_report
            primary key,
    name       varchar(150)                                                                 not null,
    value      text                                                                         not null,
    old_value  text,
    type       smallint default 0                                                           not null,
    parameters varchar(100)
);

alter table report.custom_print_form_report
    owner to postgres;

