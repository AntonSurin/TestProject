create table temp.import_parametr
(
    direct_id   integer     not null,
    member_name varchar(50) not null
);

alter table temp.import_parametr
    owner to postgres;

