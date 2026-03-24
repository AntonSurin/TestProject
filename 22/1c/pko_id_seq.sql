create sequence "1c".pko_id_seq;

alter sequence "1c".pko_id_seq owner to postgres;

alter sequence "1c".pko_id_seq owned by "1c".pko.id;

