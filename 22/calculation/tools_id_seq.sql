create sequence calculation.tools_id_seq;

alter sequence calculation.tools_id_seq owner to postgres;

alter sequence calculation.tools_id_seq owned by calculation.tools.id;

