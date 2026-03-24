create sequence law.folder_id_seq;

alter sequence law.folder_id_seq owner to postgres;

alter sequence law.folder_id_seq owned by law.folder.id;

