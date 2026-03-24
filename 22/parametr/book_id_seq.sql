create sequence parametr.book_id_seq;

alter sequence parametr.book_id_seq owner to postgres;

alter sequence parametr.book_id_seq owned by parametr.book.id;

