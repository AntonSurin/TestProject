create sequence gis.appeal_answers_id_seq;

alter sequence gis.appeal_answers_id_seq owner to postgres;

alter sequence gis.appeal_answers_id_seq owned by gis.appeal_answers.id;

