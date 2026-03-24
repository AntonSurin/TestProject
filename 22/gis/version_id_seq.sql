create sequence gis.version_id_seq;

alter sequence gis.version_id_seq owner to postgres;

alter sequence gis.version_id_seq owned by gis.version.id;

