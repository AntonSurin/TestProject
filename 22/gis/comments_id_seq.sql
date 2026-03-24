create sequence gis.comments_id_seq;

alter sequence gis.comments_id_seq owner to postgres;

alter sequence gis.comments_id_seq owned by gis.comments.id;

