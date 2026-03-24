create sequence utility.sublist_group_info_id_seq;

alter sequence utility.sublist_group_info_id_seq owner to postgres;

alter sequence utility.sublist_group_info_id_seq owned by utility.sublist_group_info.id;

