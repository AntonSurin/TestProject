create sequence calculation.tag_id_seq;

alter sequence calculation.tag_id_seq owner to postgres;

alter sequence calculation.tag_id_seq owned by calculation.tag.id;

