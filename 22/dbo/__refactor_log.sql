create table dbo.__refactor_log
(
    operation_key uuid not null
        constraint pk____refact__d3aeffdbb067a16c
            primary key
);

alter table dbo.__refactor_log
    owner to postgres;

