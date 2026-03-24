create sequence adress.street_book_id_seq;

alter sequence adress.street_book_id_seq owner to postgres;

alter sequence adress.street_book_id_seq owned by adress.street_book.id;

