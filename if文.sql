 drop function shinki_coad_settei(varchar,int);

-------------------------------------------

create function shinki_coad_settei(varchar,int)

	returns varchar as '

		declare -- 変数の宣言

			COAD_1	alias for $1; -- 一番目の引数$1をCOAD_1という別名を付ける

			COAD_2	alias for $2; -- 2番目の引数$1をCOAD_2という別名を付ける



		begin -- 処理文の始めを宣言

			if COAD_2 = 1 then -- もしCOAD_2が1の値を取った時は

			insert into hontai_option(coad_no) values(COAD_1||''-01''); -- COAD_1の文字列の後に-01を結合したものを入力

		end if; -- ifの終了を宣言

		return COAD_2; -- COAD_2を戻り値として返す

		end; -- 処理文の終了を宣言

	' language 'plpgsql'; -- 使用している言語を宣言

-------------------------------------------

select shinki_coad_settei('01',1)