create sequence dbo.sysdiagrams_diagram_id_seq;

alter sequence dbo.sysdiagrams_diagram_id_seq owner to postgres;

alter sequence dbo.sysdiagrams_diagram_id_seq owned by dbo.sysdiagrams.diagram_id;

