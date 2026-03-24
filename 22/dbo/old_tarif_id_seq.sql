create sequence dbo.old_tarif_id_seq;

alter sequence dbo.old_tarif_id_seq owner to postgres;

alter sequence dbo.old_tarif_id_seq owned by dbo.old_tarif.id;

