create table service.procedure_type
(
    id   integer default nextval('service.procedure_type_id_seq'::regclass) not null
        constraint pk_procedure_type
            primary key,
    name varchar(100)                                                       not null
);

alter table service.procedure_type
    owner to postgres;

