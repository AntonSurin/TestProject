create sequence sms.dispatch_id_seq;

alter sequence sms.dispatch_id_seq owner to postgres;

alter sequence sms.dispatch_id_seq owned by sms.dispatch.id;

