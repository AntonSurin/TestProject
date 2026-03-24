create sequence exchange.ftp_tool_id_seq;

alter sequence exchange.ftp_tool_id_seq owner to postgres;

alter sequence exchange.ftp_tool_id_seq owned by exchange.ftp_tool.id;

