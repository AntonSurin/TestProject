create sequence eco.default_price_id_seq;

alter sequence eco.default_price_id_seq owner to postgres;

alter sequence eco.default_price_id_seq owned by eco.default_price.id;

