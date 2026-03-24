create sequence "group".list_id_seq;

alter sequence "group".list_id_seq owner to postgres;

alter sequence "group".list_id_seq owned by "group".list.id;

