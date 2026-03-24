create table report.test_table_parametr
(
    id       integer default nextval('report.test_table_parametr_id_seq'::regclass) not null
        constraint pk_test_table_parametr
            primary key,
    guid     uuid,
    group_id integer,
    sum      numeric(9, 2)
);

alter table report.test_table_parametr
    owner to postgres;

