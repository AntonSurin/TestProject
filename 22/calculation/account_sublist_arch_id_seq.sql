create sequence calculation.account_sublist_arch_id_seq;

alter sequence calculation.account_sublist_arch_id_seq owner to postgres;

alter sequence calculation.account_sublist_arch_id_seq owned by calculation.account_sublist_arch.id;

