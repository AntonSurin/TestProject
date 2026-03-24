create sequence law.file_id_seq;

alter sequence law.file_id_seq owner to postgres;

alter sequence law.file_id_seq owned by law.file.id;

