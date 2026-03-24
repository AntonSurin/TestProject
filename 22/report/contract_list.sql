create table report.contract_list
(
    id        integer default nextval('report.contract_list_id_seq'::regclass) not null
        constraint pk_dbo_test_reports
            primary key,
    value     text,
    caption   text,
    name      text,
    old_value text
);

alter table report.contract_list
    owner to postgres;

