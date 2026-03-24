create sequence house.contact_id_seq;

alter sequence house.contact_id_seq owner to postgres;

alter sequence house.contact_id_seq owned by house.contact.id;

