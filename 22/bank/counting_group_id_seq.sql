create sequence bank.counting_group_id_seq;

alter sequence bank.counting_group_id_seq owner to postgres;

alter sequence bank.counting_group_id_seq owned by bank.counting_group.id;

