create sequence house.access_id_seq;

alter sequence house.access_id_seq owner to postgres;

alter sequence house.access_id_seq owned by house.access.id;

