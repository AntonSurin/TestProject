create sequence recalculation.account_sublist_id_seq;

alter sequence recalculation.account_sublist_id_seq owner to postgres;

alter sequence recalculation.account_sublist_id_seq owned by recalculation.account_sublist.id;

