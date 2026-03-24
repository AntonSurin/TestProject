create table benefit.list
(
    id              integer  default nextval('benefit.list_id_seq'::regclass) not null
        constraint pk_list_7
            primary key,
    code            varchar(10)                                               not null,
    name            varchar(500)                                              not null,
    source_by_name  smallint                                                  not null,
    percent_housing smallint default 0                                        not null,
    percent_utility smallint default 0                                        not null
);

alter table benefit.list
    owner to postgres;

