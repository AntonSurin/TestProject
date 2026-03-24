create table input.parametr
(
    id            integer default nextval('input.parametr_id_seq'::regclass) not null
        constraint pk_input_parametr
            primary key,
    parametr_name varchar(20)                                                not null,
    formula       varchar(4000),
    sublist_id    integer
);

alter table input.parametr
    owner to postgres;

