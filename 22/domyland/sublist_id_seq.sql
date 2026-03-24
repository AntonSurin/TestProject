create sequence domyland.sublist_id_seq;

alter sequence domyland.sublist_id_seq owner to postgres;

alter sequence domyland.sublist_id_seq owned by domyland.sublist.id;

