create sequence benefit.list_id_seq;

alter sequence benefit.list_id_seq owner to postgres;

alter sequence benefit.list_id_seq owned by benefit.list.id;

