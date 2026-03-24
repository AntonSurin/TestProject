create table gis.book
(
    id          integer default nextval('gis.book_id_seq'::regclass) not null
        constraint pk_gis_book
            primary key,
    guid        uuid                                                 not null,
    code        text,
    description text
);

alter table gis.book
    owner to postgres;

