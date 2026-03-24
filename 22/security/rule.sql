create table security.rule
(
    id         integer default nextval('security.rule_id_seq'::regclass) not null
        constraint pk_rule
            primary key,
    name       varchar(100)                                              not null,
    short_name varchar(50)                                               not null
);

alter table security.rule
    owner to postgres;

