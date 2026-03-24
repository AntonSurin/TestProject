create sequence gis.doi_person_id_seq;

alter sequence gis.doi_person_id_seq owner to postgres;

alter sequence gis.doi_person_id_seq owned by gis.doi_person.id;

