create sequence law.installment_id_seq;

alter sequence law.installment_id_seq owner to postgres;

alter sequence law.installment_id_seq owned by law.installment.id;

