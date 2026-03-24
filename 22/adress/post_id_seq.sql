create sequence adress.post_id_seq;

alter sequence adress.post_id_seq owner to postgres;

alter sequence adress.post_id_seq owned by adress.post.id;

