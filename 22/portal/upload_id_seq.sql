create sequence portal.upload_id_seq;

alter sequence portal.upload_id_seq owner to postgres;

alter sequence portal.upload_id_seq owned by portal.upload.id;

