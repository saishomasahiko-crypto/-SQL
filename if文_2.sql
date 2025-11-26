 drop function shinki_coad_settei_2(varchar,int);

create function shinki_coad_settei_2(varchar,int)

	returns varchar as '

		declare

			COAD_1	alias for $1;

			COAD_2	alias for $2;

-----------------------------------

		begin

			if COAD_2 = 1 then

			insert into hontai_option(coad_no) values(COAD_1||''-01''); 

----------------------------------

			else if COAD_2 = 2 then

			insert into hontai_option(coad_no) values(COAD_1||''-01'');

			insert into hontai_option(coad_no) values(COAD_1||''-02'');

			end if;

		end if;

----------------------------------

		return COAD_2;

		end;

	' language 'plpgsql';

-------------------------------------------

select shinki_coad_settei_2('001-001-01-000001',1)