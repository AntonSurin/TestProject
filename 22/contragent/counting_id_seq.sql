create sequence contragent.counting_id_seq;

alter sequence contragent.counting_id_seq owner to postgres;

alter sequence contragent.counting_id_seq owned by contragent.counting.id;

