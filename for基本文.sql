drop function test_loop(int);

create function test_loop(int)

	returns varchar as '

		declare -- 変数の宣言

			COAD	alias for $1; -- 一番目の引数$1をCOAD_1という別名を付ける

		begin -- 処理文の始めを宣言

--------------------------------------------

for i in 1..COAD loop

insert into hontai_option(coad_no) values( i );

end loop;

--------------------------------------------


		return COAD; -- COADを戻り値として返す

		end; -- 処理文の終了を宣言

	' language 'plpgsql'; -- 使用している言語を宣言

-------------------------------------------

select test_loop(1)