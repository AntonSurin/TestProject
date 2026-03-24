create sequence gis.hand_book_id_seq;

alter sequence gis.hand_book_id_seq owner to postgres;

alter sequence gis.hand_book_id_seq owned by gis.hand_book.id;

