create sequence benefit.sublist_calc_id_seq;

alter sequence benefit.sublist_calc_id_seq owner to postgres;

alter sequence benefit.sublist_calc_id_seq owned by benefit.sublist_calc.id;

