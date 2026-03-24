create table report.table_parametr
(
    id        integer default nextval('report.table_parametr_id_seq'::regclass) not null
        constraint pk_table_parametr
            primary key,
    guid      uuid                                                              not null,
    object_id integer                                                           not null
);

alter table report.table_parametr
    owner to postgres;

