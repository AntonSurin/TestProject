create sequence contragent.reserve_id_seq;

alter sequence contragent.reserve_id_seq owner to postgres;

alter sequence contragent.reserve_id_seq owned by contragent.reserve.id;

