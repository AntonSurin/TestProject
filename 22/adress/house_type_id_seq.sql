create sequence adress.house_type_id_seq;

alter sequence adress.house_type_id_seq owner to postgres;

alter sequence adress.house_type_id_seq owned by adress.house_type.id;

