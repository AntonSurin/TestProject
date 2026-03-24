create sequence sms.template_id_seq;

alter sequence sms.template_id_seq owner to postgres;

alter sequence sms.template_id_seq owned by sms.template.id;

