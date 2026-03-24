create sequence parametr.house_id_seq;

alter sequence parametr.house_id_seq owner to postgres;

alter sequence parametr.house_id_seq owned by parametr.house.id;

