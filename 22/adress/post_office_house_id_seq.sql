create sequence adress.post_office_house_id_seq;

alter sequence adress.post_office_house_id_seq owner to postgres;

alter sequence adress.post_office_house_id_seq owned by adress.post_office_house.id;

