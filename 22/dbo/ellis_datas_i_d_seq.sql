create sequence dbo.ellis_datas_i_d_seq;

alter sequence dbo.ellis_datas_i_d_seq owner to postgres;

alter sequence dbo.ellis_datas_i_d_seq owned by dbo.ellis_datas.i_d;

