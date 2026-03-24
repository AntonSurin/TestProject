create sequence gis.outage_service_code_id_seq;

alter sequence gis.outage_service_code_id_seq owner to postgres;

alter sequence gis.outage_service_code_id_seq owned by gis.outage_service_code.id;

