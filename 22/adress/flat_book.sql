create table adress.flat_book
(
    id            smallint default nextval('adress.flat_book_id_seq'::regclass) not null
        constraint pk_sprav_kvart
            primary key,
    name          varchar(20)                                                   not null,
    short_name    varchar(10)                                                   not null,
    domyland_code smallint
);

alter table adress.flat_book
    owner to postgres;

create unique index flat_book_idx_id_name
    on adress.flat_book (id) include (short_name);

create unique index flat_book_ix_adress_flat_book_name_short_name
    on adress.flat_book (name, short_name);

