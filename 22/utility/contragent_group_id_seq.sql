create sequence utility.contragent_group_id_seq;

alter sequence utility.contragent_group_id_seq owner to postgres;

alter sequence utility.contragent_group_id_seq owned by utility.contragent_group.id;

