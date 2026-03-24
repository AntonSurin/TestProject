create sequence contragent.parametr_id_seq;

alter sequence contragent.parametr_id_seq owner to postgres;

alter sequence contragent.parametr_id_seq owned by contragent.parametr.id;

