create table dbo.__migration_history
(
    migration_id    varchar(150) not null,
    context_key     varchar(300) not null,
    model           bytea        not null,
    product_version varchar(32)  not null,
    constraint pk_dbo__migration_history
        primary key (migration_id, context_key)
);

alter table dbo.__migration_history
    owner to postgres;

