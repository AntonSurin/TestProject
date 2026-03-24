create sequence report.voting_id_seq;

alter sequence report.voting_id_seq owner to postgres;

alter sequence report.voting_id_seq owned by report.voting.id;

