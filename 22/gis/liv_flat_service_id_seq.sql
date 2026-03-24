create sequence gis.liv_flat_service_id_seq;

alter sequence gis.liv_flat_service_id_seq owner to postgres;

alter sequence gis.liv_flat_service_id_seq owned by gis.liv_flat_service.id;

