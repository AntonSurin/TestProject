create sequence person.agent_id_seq;

alter sequence person.agent_id_seq owner to postgres;

alter sequence person.agent_id_seq owned by person.agent.id;

