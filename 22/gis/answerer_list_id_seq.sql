create sequence gis.answerer_list_id_seq;

alter sequence gis.answerer_list_id_seq owner to postgres;

alter sequence gis.answerer_list_id_seq owned by gis.answerer_list.id;

