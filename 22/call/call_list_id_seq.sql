create sequence call.call_list_id_seq;

alter sequence call.call_list_id_seq owner to postgres;

alter sequence call.call_list_id_seq owned by call.call_list.id;

