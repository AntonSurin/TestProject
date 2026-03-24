create sequence dbo.temp_contact_id_seq;

alter sequence dbo.temp_contact_id_seq owner to postgres;

alter sequence dbo.temp_contact_id_seq owned by dbo.temp_contact.id;

