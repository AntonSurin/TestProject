create table report.type
(
    id   integer default nextval('report.type_id_seq'::regclass) not null
        constraint pk_report_type
            primary key,
    name varchar(50)
);

alter table report.type
    owner to postgres;

