create table service.procedure
(
    id          integer default nextval('service.procedure_id_seq'::regclass) not null
        constraint pk_procedure
            primary key,
    name        varchar(50)                                                   not null,
    description varchar(50),
    type_id     integer                                                       not null
        constraint fk_procedure_procedure_type
            references service.procedure_type
);

alter table service.procedure
    owner to postgres;

