create sequence gis.volume_id_seq;

alter sequence gis.volume_id_seq owner to postgres;

alter sequence gis.volume_id_seq owned by gis.volume.id;

