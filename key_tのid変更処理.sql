 drop function key_t_id_henkou(varchar);

create function key_t_id_henkou(varchar)

	returns varchar as '

		declare -- 変数の宣言

			COAD_1	alias for $1; -- 一番目の引数$1をCOAD_1という別名を付ける

		begin -- 処理文の始めを宣言
		
		update key_t set id = substring(box_1  from 1 for 17);


		return COAD_1; -- COAD_1を戻り値として返す

		end; -- 処理文の終了を宣言

	' language 'plpgsql'; -- 使用している言語を宣言

-------------------------------------------

select key_t_id_henkou(varchar)