create sequence gis.account_individual_service_id_seq;

alter sequence gis.account_individual_service_id_seq owner to postgres;

alter sequence gis.account_individual_service_id_seq owned by gis.account_individual_service.id;

