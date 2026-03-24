create sequence eco.work_pricelist_id_seq;

alter sequence eco.work_pricelist_id_seq owner to postgres;

alter sequence eco.work_pricelist_id_seq owned by eco.work_pricelist.id;

