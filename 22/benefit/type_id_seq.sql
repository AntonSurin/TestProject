create sequence benefit.type_id_seq;

alter sequence benefit.type_id_seq owner to postgres;

alter sequence benefit.type_id_seq owned by benefit.type.id;

