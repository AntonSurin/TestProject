create sequence service.comment_id_seq;

alter sequence service.comment_id_seq owner to postgres;

alter sequence service.comment_id_seq owned by service.comment.id;

