create sequence dbo.person_after_parses_id_seq;

alter sequence dbo.person_after_parses_id_seq owner to postgres;

alter sequence dbo.person_after_parses_id_seq owned by dbo.person_after_parses.id;

