create sequence organization.cashbox_id_seq;

alter sequence organization.cashbox_id_seq owner to postgres;

alter sequence organization.cashbox_id_seq owned by organization.cashbox.id;

