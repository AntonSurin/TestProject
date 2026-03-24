create table report.list
(
    id         integer default nextval('report.list_id_seq'::regclass) not null
        constraint pk_list_9
            primary key,
    name       varchar(200)                                            not null,
    type_id    integer,
    parameters text
);

alter table report.list
    owner to postgres;

