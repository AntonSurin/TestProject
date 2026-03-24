create sequence service.single_user_request_id_seq;

alter sequence service.single_user_request_id_seq owner to postgres;

alter sequence service.single_user_request_id_seq owned by service.single_user_request.id;

