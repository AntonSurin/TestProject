create sequence tarif.house_tarif_id_seq;

alter sequence tarif.house_tarif_id_seq owner to postgres;

alter sequence tarif.house_tarif_id_seq owned by tarif.house_tarif.id;

