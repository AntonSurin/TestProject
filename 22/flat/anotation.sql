create table flat.anotation
(
    id      integer default nextval('flat.anotation_id_seq'::regclass) not null
        constraint pk_table_1
            primary key,
    flat_id integer                                                    not null
        constraint fk_anotation_flat
            references adress.flat
            on update cascade,
    text    text
);

alter table flat.anotation
    owner to postgres;

