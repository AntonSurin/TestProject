create table security.audit
(
    date      timestamp(3) not null,
    "user"    varchar(50),
    statement text,
    machine   varchar(50)
);

alter table security.audit
    owner to postgres;

