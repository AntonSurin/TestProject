create sequence counter.counters_in_group_id_seq;

alter sequence counter.counters_in_group_id_seq owner to postgres;

alter sequence counter.counters_in_group_id_seq owned by counter.counters_in_group.id;

