create sequence benefit.calculation_id_seq;

alter sequence benefit.calculation_id_seq owner to postgres;

alter sequence benefit.calculation_id_seq owned by benefit.calculation.id;

