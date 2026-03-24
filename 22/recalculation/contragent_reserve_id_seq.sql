create sequence recalculation.contragent_reserve_id_seq;

alter sequence recalculation.contragent_reserve_id_seq owner to postgres;

alter sequence recalculation.contragent_reserve_id_seq owned by recalculation.contragent_reserve.id;

