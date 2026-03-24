create sequence sms.send_result_id_seq;

alter sequence sms.send_result_id_seq owner to postgres;

alter sequence sms.send_result_id_seq owned by sms.send_result.id;

