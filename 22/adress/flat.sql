create table adress.flat
(
    id                  integer default nextval('adress.flat_id_seq'::regclass) not null
        constraint pk_apartment
            primary key,
    house_id            integer                                                 not null,
    flat_book_id        smallint                                                not null,
    name                varchar(30)                                             not null,
    gis_name            uuid,
    order_id            smallint,
    address_parser_guid uuid
);

alter table adress.flat
    owner to postgres;

create index flat_ix_flat_flat_book_id
    on adress.flat (flat_book_id);

create index flat_ix_flat_house_id
    on adress.flat (house_id);

create index flat_non_clustered_index_20150416_172623
    on adress.flat (house_id) include (flat_book_id, name);

