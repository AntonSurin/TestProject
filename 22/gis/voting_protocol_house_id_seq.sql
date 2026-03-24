create sequence gis.voting_protocol_house_id_seq;

alter sequence gis.voting_protocol_house_id_seq owner to postgres;

alter sequence gis.voting_protocol_house_id_seq owned by gis.voting_protocol_house.id;

