create sequence gis.message_id_seq;

alter sequence gis.message_id_seq owner to postgres;

alter sequence gis.message_id_seq owned by gis.message.id;

