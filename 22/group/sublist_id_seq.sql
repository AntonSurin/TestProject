create sequence "group".sublist_id_seq;

alter sequence "group".sublist_id_seq owner to postgres;

alter sequence "group".sublist_id_seq owned by "group".sublist.id;

