create function adress.get_responsible(_account_id integer, OUT _fio text) returns text
    language plpgsql
as
$$
begin
		
	_fio =	(
				select string_agg(cl.full_name, ', ')
				from contragent.account ca
					inner join contragent.owner_documents od on ca.id = od.contragent_account_id
					inner join contragent.list cl on cl.id = ca.contragent_id
				where ca.account_id = _account_id 
					and od.date_end is null 
					and ca.is_responsible = true
			);

end;
$$;

comment on function adress.get_responsible(integer, out text) is '=============================================
 Author:		Глещинский Д.В.
 Create date: <Create Date, ,>
 Description:	Возвращает имя собственника организации
 =============================================';

alter function adress.get_responsible(integer, out text) owner to postgres;

