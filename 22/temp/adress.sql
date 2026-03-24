create table temp.adress
(
    cod_h   varchar(10) not null,
    cod_f   varchar(50) not null,
    flat_id integer     not null
);

alter table temp.adress
    owner to postgres;

