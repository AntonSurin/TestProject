create sequence adress.region_id_seq;

alter sequence adress.region_id_seq owner to postgres;

alter sequence adress.region_id_seq owned by adress.region.id;

