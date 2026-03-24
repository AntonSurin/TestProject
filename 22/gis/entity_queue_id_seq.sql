create sequence gis.entity_queue_id_seq;

alter sequence gis.entity_queue_id_seq owner to postgres;

alter sequence gis.entity_queue_id_seq owned by gis.entity_queue.id;

