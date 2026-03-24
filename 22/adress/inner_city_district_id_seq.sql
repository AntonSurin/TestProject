create sequence adress.inner_city_district_id_seq;

alter sequence adress.inner_city_district_id_seq owner to postgres;

alter sequence adress.inner_city_district_id_seq owned by adress.inner_city_district.id;

