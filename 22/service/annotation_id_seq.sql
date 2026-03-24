create sequence service.annotation_id_seq;

alter sequence service.annotation_id_seq owner to postgres;

alter sequence service.annotation_id_seq owned by service.annotation.id;

