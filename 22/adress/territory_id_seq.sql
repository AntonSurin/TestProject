create sequence adress.territory_id_seq;

alter sequence adress.territory_id_seq owner to postgres;

alter sequence adress.territory_id_seq owned by adress.territory.id;

