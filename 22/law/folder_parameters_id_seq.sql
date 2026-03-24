create sequence law.folder_parameters_id_seq;

alter sequence law.folder_parameters_id_seq owner to postgres;

alter sequence law.folder_parameters_id_seq owned by law.folder_parameters.id;

