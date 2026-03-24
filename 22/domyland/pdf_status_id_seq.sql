create sequence domyland.pdf_status_id_seq;

alter sequence domyland.pdf_status_id_seq owner to postgres;

alter sequence domyland.pdf_status_id_seq owned by domyland.pdf_status.id;

