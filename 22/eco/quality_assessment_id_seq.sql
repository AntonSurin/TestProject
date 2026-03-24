create sequence eco.quality_assessment_id_seq;

alter sequence eco.quality_assessment_id_seq owner to postgres;

alter sequence eco.quality_assessment_id_seq owned by eco.quality_assessment.id;

