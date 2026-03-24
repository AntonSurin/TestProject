create sequence adress.flat_id_seq;

alter sequence adress.flat_id_seq owner to postgres;

alter sequence adress.flat_id_seq owned by adress.flat.id;

