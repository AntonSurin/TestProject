create sequence gis.book_id_seq;

alter sequence gis.book_id_seq owner to postgres;

alter sequence gis.book_id_seq owned by gis.book.id;

