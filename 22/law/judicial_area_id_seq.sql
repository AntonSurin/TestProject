create sequence law.judicial_area_id_seq;

alter sequence law.judicial_area_id_seq owner to postgres;

alter sequence law.judicial_area_id_seq owned by law.judicial_area.id;

