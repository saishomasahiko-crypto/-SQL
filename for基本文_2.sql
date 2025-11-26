 -- 関数始まり---------------------------------------------------------------------------------------------------------------

create function test_loop_2(varchar, varchar, int, int, int, int, int, float8,float8, varchar, varchar, float8)

	returns varchar as '

		declare -- 変数の宣言

			COAD_FRONT		alias for $1; 

			COAD_BACK		alias for $2; 

			COAD			alias for $3; 

			SHOUKIN_DATA		alias for $4;

			HONSU_DATA		alias for $5; 

			HONTAI_KOUCHIN_DATA	alias for $6;

 			P2_DATA			alias for $7;

			NEBIKI_RITSU_DATA	alias for $8;

			SHOUHI_ZEI_DATA		alias for $9;

			SONOTA_DATA		alias for $10;

			TANI_DATA		alias for $11;

			UWANOSE_DATA		alias for $12;

		begin -- 処理文の始めを宣言

for i in 1..COAD loop

insert into hontai_option(coad_no, shoukin, honsu, hontai_kouchin, p2, nebiki_ritsu, shouhi_zei, sonota,

				 tani, uwamose) 

	values(COAD_FRONT||lpad(i, 6, 0)||COAD_BACK, SHOUKIN_DATA, HONSU_DATA, HONTAI_KOUCHIN_DATA, 

		P2_DATA, NEBIKI_RITSU_DATA, SHOUHI_ZEI_DATA, SONOTA_DATA, TANI_DATA, UWANOSE_DATA) ;

-----------------------------

			if COAD_BACK = ''-01'' then

insert into key_t(id, box_1) values(COAD_FRONT||lpad(i, 6, 0),COAD_FRONT||lpad(i, 6, 0)||''-01''); 

			else if COAD_BACK = ''-02'' then

update key_t set box_2 = COAD_FRONT||lpad(i, 6, 0)||''-02'' where id = COAD_FRONT||lpad(i, 6, 0);

			else if COAD_BACK = ''-03'' then

update key_t set box_3 = COAD_FRONT||lpad(i, 6, 0)||''-03'' where id = COAD_FRONT||lpad(i, 6, 0);

			else if COAD_BACK = ''-04'' then

update key_t set box_4 = COAD_FRONT||lpad(i, 6, 0)||''-04'' where id = COAD_FRONT||lpad(i, 6, 0);

			else if COAD_BACK = ''-05'' then

update key_t set box_5 = COAD_FRONT||lpad(i, 6, 0)||''-05'' where id = COAD_FRONT||lpad(i, 6, 0);

			else if COAD_BACK = ''-06'' then

update key_t set box_6 = COAD_FRONT||lpad(i, 6, 0)||''-06'' where id = COAD_FRONT||lpad(i, 6, 0);

			else if COAD_BACK = ''-07'' then

update key_t set box_7 = COAD_FRONT||lpad(i, 6, 0)||''-07'' where id = COAD_FRONT||lpad(i, 6, 0);

			else if COAD_BACK = ''-08'' then

update key_t set box_8 = COAD_FRONT||lpad(i, 6, 0)||''-08'' where id = COAD_FRONT||lpad(i, 6, 0);

			else if COAD_BACK = ''-09'' then

update key_t set box_9 = COAD_FRONT||lpad(i, 6, 0)||''-09'' where id = COAD_FRONT||lpad(i, 6, 0);

			else if COAD_BACK = ''-10'' then

update key_t set box_10 = COAD_FRONT||lpad(i, 6, 0)||''-10'' where id = COAD_FRONT||lpad(i, 6, 0);
------------------------------------------------------

		end if; -- ifの終了を宣言

		end if; -- ifの終了を宣言

		end if; -- ifの終了を宣言

		end if; -- ifの終了を宣言

		end if; -- ifの終了を宣言

		end if; -- ifの終了を宣言

		end if; -- ifの終了を宣言

		end if; -- ifの終了を宣言

		end if; -- ifの終了を宣言

		end if; -- ifの終了を宣言
------------------------------------------------------

end loop;

		return COAD_FRONT; -- COADを戻り値として返す

		end; -- 処理文の終了を宣言

	' language 'plpgsql'; -- 使用している言語を宣言

 -- 関数終わり---------------------------------------------------------------------------------------------------------------

--------------------------------------------------------------------------------------------------------------------------

-- マスターコードを(001-001-01-******-**)から(001-001-01-******-**)まで一括でhontai_optionにinsertする

drop function test_loop_2(varchar, varchar, int, int, int, int, int, float8, float8, varchar, varchar, float8);  --削除文

--------------------------------------------------------------------------------------------------------------------------

-- select test_loop_2('コードの前半部分','コードの後半部分', 取得するコードの範囲, 賞金, 本数, 本体工賃, ｐ２, 値引率, 消費税,
--			その他, 単位, 上乗せ率)

select test_loop_2('001-010-01-','-01', 100, 10000,4, 167000,100000, 0.8, 0.05, 'yulax_h', '台', 0.75)  --実行文

--------------------------------------------------------------------------------------------------------------------------

delete from key_t where id not like '001-001-%'; -- 本体オプションのテストデータ削除

delete from hontai_option where coad_no not like '001-001-%'; -- 本体オプションのテストデータ削除

