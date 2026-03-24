create sequence gis.doi_document_id_seq;

alter sequence gis.doi_document_id_seq owner to postgres;

alter sequence gis.doi_document_id_seq owned by gis.doi_document.id;

