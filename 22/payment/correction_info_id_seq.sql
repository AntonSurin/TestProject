create sequence payment.correction_info_id_seq;

alter sequence payment.correction_info_id_seq owner to postgres;

alter sequence payment.correction_info_id_seq owned by payment.correction_info.id;

