create table period.procedure
(
    id          integer default nextval('period.procedure_id_seq'::regclass) not null
        constraint pk_procedure
            primary key,
    name        varchar(200),
    description varchar(200)
);

alter table period.procedure
    owner to postgres;

