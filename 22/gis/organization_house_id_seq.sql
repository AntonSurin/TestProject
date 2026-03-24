create sequence gis.organization_house_id_seq;

alter sequence gis.organization_house_id_seq owner to postgres;

alter sequence gis.organization_house_id_seq owned by gis.organization_house.id;

