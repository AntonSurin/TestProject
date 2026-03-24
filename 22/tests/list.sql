create table tests.list
(
    id                integer default nextval('tests.list_id_seq'::regclass) not null
        constraint pk_tests
            primary key,
    call_context      integer,
    name              varchar(255)                                           not null,
    proc_name         varchar(50)                                            not null,
    warning_text      text,
    is_parameter_need boolean default false                                  not null
);

alter table tests.list
    owner to postgres;

