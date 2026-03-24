create sequence parametr.input_sub_list_id_seq;

alter sequence parametr.input_sub_list_id_seq owner to postgres;

alter sequence parametr.input_sub_list_id_seq owned by parametr.input_sub_list.id;

