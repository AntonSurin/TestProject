create sequence benefit.people_id_seq;

alter sequence benefit.people_id_seq owner to postgres;

alter sequence benefit.people_id_seq owned by benefit.people.id;

