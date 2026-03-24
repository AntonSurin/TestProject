create table report.configuration
(
    id          integer default nextval('report.configuration_id_seq'::regclass) not null
        constraint pk_configuration
            primary key,
    name        varchar(50)                                                      not null,
    json_values text                                                             not null
);

alter table report.configuration
    owner to postgres;

