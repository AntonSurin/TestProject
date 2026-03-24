create sequence gis.volume_quality_common_id_seq;

alter sequence gis.volume_quality_common_id_seq owner to postgres;

alter sequence gis.volume_quality_common_id_seq owned by gis.volume_quality_common.id;

