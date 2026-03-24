create sequence gis.doi_org_data_id_seq;

alter sequence gis.doi_org_data_id_seq owner to postgres;

alter sequence gis.doi_org_data_id_seq owned by gis.doi_org_data.id;

