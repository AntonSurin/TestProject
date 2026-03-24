create table parametr.book
(
    id           integer default nextval('parametr.book_id_seq'::regclass) not null
        constraint pk_book
            primary key,
    parametr_id  integer                                                   not null
        constraint fk_book_list
            references parametr.list
            on update cascade on delete cascade,
    number       varchar(5),
    order_number integer,
    name         varchar(100)                                              not null
);

alter table parametr.book
    owner to postgres;

create index book_ix_book_parametr_id
    on parametr.book (parametr_id);

create unique index book_non_clustered_index_20150416_172217
    on parametr.book (parametr_id, number, name);

