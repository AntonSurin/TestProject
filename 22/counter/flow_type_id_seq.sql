create sequence counter.flow_type_id_seq;

alter sequence counter.flow_type_id_seq owner to postgres;

alter sequence counter.flow_type_id_seq owned by counter.flow_type.id;

