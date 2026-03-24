create sequence gis.operations_list_id_seq;

alter sequence gis.operations_list_id_seq owner to postgres;

alter sequence gis.operations_list_id_seq owned by gis.operations_list.id;

