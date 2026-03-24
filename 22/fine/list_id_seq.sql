create sequence fine.list_id_seq;

alter sequence fine.list_id_seq owner to postgres;

alter sequence fine.list_id_seq owned by fine.list.id;

