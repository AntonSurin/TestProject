create sequence parametr.catalog_id_seq;

alter sequence parametr.catalog_id_seq owner to postgres;

alter sequence parametr.catalog_id_seq owned by parametr.catalog.id;

