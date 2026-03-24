create sequence connection.house_id_seq;

alter sequence connection.house_id_seq owner to postgres;

alter sequence connection.house_id_seq owned by connection.house.id;

