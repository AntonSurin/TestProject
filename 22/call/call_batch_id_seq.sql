create sequence call.call_batch_id_seq;

alter sequence call.call_batch_id_seq owner to postgres;

alter sequence call.call_batch_id_seq owned by call.call_batch.id;

