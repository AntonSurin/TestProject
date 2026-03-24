create sequence sms.batch_id_seq;

alter sequence sms.batch_id_seq owner to postgres;

alter sequence sms.batch_id_seq owned by sms.batch.id;

