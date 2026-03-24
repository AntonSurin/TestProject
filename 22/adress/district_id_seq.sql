create sequence adress.district_id_seq;

alter sequence adress.district_id_seq owner to postgres;

alter sequence adress.district_id_seq owned by adress.district.id;

