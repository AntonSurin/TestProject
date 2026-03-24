create table adress.street_book
(
    id         integer default nextval('adress.street_book_id_seq'::regclass) not null
        constraint pk_sprav_street
            primary key,
    name       varchar(255)                                                   not null,
    short_name varchar(30)                                                    not null
);

alter table adress.street_book
    owner to postgres;

