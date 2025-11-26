入荷予約メールテンプレート
drop yoyaku_mail_tp

CREATE TABLE yoyaku_mail_tp(

	ca_id			varchar(100)	NOT NULL	-- サイトの区分けコード
	,subject			text			NOT NULL	-- 題名
	,message			text			NOT NULL	-- -本文
	,PRIMARY KEY(ca_id)

)

一言メッセージ

drop table hitokoto_m

CREATE TABLE hitokoto_m(

	hitokoto_id		SERIAL			NOT NULL	-- 連番
	,s_id			varchar(100)	NOT NULL	-- 商品コード
	,url			text			NOT NULL	-- ページのURL
	,n_name			text			NOT NULL	-- 投稿者ニックネーム
	,comment		text			NOT NULL	-- コメント
	,h_flug			varchar(10)		NOT NULL	-- 投稿フラグ　0で保留又は非表示、1で表示
	,hitokoto_day	varchar(30)		NOT NULL	-- 投稿日時

	,PRIMARY KEY(hitokoto_id)

)

my-shop 重点ブランド・商品カテゴリー

drop table sub_ca_shop

CREATE TABLE sub_ca_shop(

	sub_ca_id		SERIAL	NOT NULL	-- 
	,item_id		varchar(200)		NOT NULL	-- 
	,sh_name		varchar(200)		NOT NULL	-- 

	,PRIMARY KEY(sub_ca_id	)

)

my-shop ブランド・カテゴリー

drop table ca_s_shouhin

CREATE TABLE ca_s_shouhin
(
  sh_name varchar(200) NOT NULL,
  sh_maker varchar(200) NOT NULL,
  yoyaku varchar(20),
  PRIMARY KEY (sh_name)
) 

-- my-shop 商品カテゴリー

drop table ca_s_bland

CREATE TABLE ca_s_bland
(
  item_id varchar(200) NOT NULL,
  item_name varchar(200) NOT NULL,
  PRIMARY KEY (item_id)
) 

--  Victoy Wave 時計　商品テーブル

商品入荷待ちユーザー

CREATE TABLE watch_yoyaku
(
  watch_yoyaku_id 	serial				NOT NULL	-- 連番
  ,coad 				varchar(100)	NOT NULL	-- 商品コード
  ,item_name 		text				NOT NULL	-- 商品名
  ,url 				text				NOT NULL	-- 商品掲載ページ
  ,renraku 			varchar(20)			NOT NULL	-- 連絡方法
  ,renraku_value 	text				NOT NULL	-- メールまたは携帯
  ,kokyaku			text				NOT NULL	-- 顧客名
  ,shori 			varchar(10)			NOT NULL	-- 処理フラグ 0未確認  1確認  2入荷通知済み　3購入済み
  ,uketsuke_day 	varchar(100)					-- 受付日時
  ,tsuuchi_day 		varchar(100)					-- 通知日時
  ,buy_day 			varchar(100)					-- 購入日時

  ,PRIMARY KEY (watch_yoyaku_id)
) 

drop table all_v_wave_t

CREATE TABLE all_v_wave_t(

	shouhin_id				varchar(100)	NOT NULL				-- 商品コード
	,sh_name				varchar(100)	NOT NULL				-- メーカー名、表示する一般名
	,sh_name_full			varchar(250)	NOT NULL				-- 商品名(フル)
	,sh_maker				varchar(100)							-- メーカー名、メーカー・コード　処理上と表示にも使用
	,sh_sankou_joudai		int										-- 参考上代　現在使用せず 1はG-SHOCK、Baby-G、2はクロノ以外の男性用時計、3は女性用、4は男性用クロノ、5はオプション、6は置時計
	,sh_suishou_kakaku		int										-- 推奨売価　問屋推奨価格
	,sh_hanbai_kakaku		int				NOT NULL				-- 販売価格　サイト表示価格
	,sh_shire_kakaku		int				NOT NULL				-- 仕入れ価格
	,sh_setsumei			text									-- 商品説明文
	,sh_size				varchar(250)							-- サイズ
	,sh_sozai				varchar(250)							-- 素材
	,sh_shiyou				text									-- 仕様
	,sh_fuzoku				text									-- 付属品
	,sh_hoshou				varchar(100)							-- 保証期間
	,sh_sankou_kakaku		varchar(250)							-- 参考価格
	,sh_gazou_pc_1			varchar(100)							-- 商品画像-1リスト用(PC)
	,sh_gazou_pc_2			varchar(100)							-- 商品画像-2(PC)
	,sh_gazou_pc_3			varchar(100)							-- 商品画像-3(PC)
	,sh_gazou_pc_4			varchar(100)							-- 商品画像-4(PC)
	,sh_gazou_kt_1			varchar(100)							-- 商品画像-1(KT)
	,sh_gazou_kt_2			varchar(100)							-- 商品画像-2(KT)
	,sh_gazou_kt_3			varchar(100)							-- 商品画像-3(KT)
	,sh_zaiko_f				varchar(4)		NOT NULL	default 1	-- 在庫フラグ　0で在庫無しで画面表示、1で在庫有り、2で在庫無しで画面表示無し、3で在庫残り僅か
	,sh_osusume_f			varchar(4)		NOT NULL	default 0	-- お勧め商品　0でお勧め無し、1でパソコン、2でパソコン、携帯共に（現在、携帯では画面スペースを考慮して設定無し）
	,sh_shiire_f			varchar(50)		NOT NULL				-- 仕入先フラグ　k_bnetは株式会社ビーネット、
	,sh_day					varchar(30)								-- データ登録日付　2008-02-15のフォーマット
	,view					varchar(10)								-- データを非表示、表示を切り替えるフラグ、「null」で非表示、「on」で表示　画像の転送が完了してからフラグを立てる

	,PRIMARY KEY(shouhin_id)

)


-- 時計　商品テーブル

drop table all_shouhin_t

CREATE TABLE all_shouhin_t(

	shouhin_id				varchar(100)	NOT NULL				-- 商品コード
	,sh_name				varchar(100)	NOT NULL				-- メーカー名、表示する一般名
	,sh_name_full			varchar(250)	NOT NULL				-- 商品名(フル)
	,sh_maker				varchar(100)							-- メーカー名、メーカー・コード　処理上と表示にも使用
	,sh_sankou_joudai		int										-- 参考上代　現在使用せず 1はG-SHOCK、Baby-G、2はクロノ以外の男性用時計、3は女性用、4は男性用クロノ、5はオプション、6は置時計
	,sh_suishou_kakaku		int										-- 推奨売価　問屋推奨価格
	,sh_hanbai_kakaku		int				NOT NULL				-- 販売価格　サイト表示価格
	,sh_shire_kakaku		int				NOT NULL				-- 仕入れ価格
	,sh_setsumei			text									-- 商品説明文
	,sh_size				varchar(250)							-- サイズ
	,sh_sozai				varchar(250)							-- 素材
	,sh_shiyou				text									-- 仕様
	,sh_fuzoku				text									-- 付属品
	,sh_hoshou				varchar(100)							-- 保証期間
	,sh_sankou_kakaku		varchar(250)							-- 参考価格
	,sh_gazou_pc_1			varchar(100)							-- 商品画像-1リスト用(PC)
	,sh_gazou_pc_2			varchar(100)							-- 商品画像-2(PC)
	,sh_gazou_pc_3			varchar(100)							-- 商品画像-3(PC)
	,sh_gazou_pc_4			varchar(100)							-- 商品画像-4(PC)
	,sh_gazou_kt_1			varchar(100)							-- 商品画像-1(KT)
	,sh_gazou_kt_2			varchar(100)							-- 商品画像-2(KT)
	,sh_gazou_kt_3			varchar(100)							-- 商品画像-3(KT)
	,sh_zaiko_f				varchar(4)		NOT NULL	default 1	-- 在庫フラグ　0で在庫無しで画面表示、1で在庫有り、2で在庫無しで画面表示無し、3で在庫残り僅か
	,sh_osusume_f			varchar(4)		NOT NULL	default 0	-- お勧め商品　0でお勧め無し、1でパソコン、2でパソコン、携帯共に（現在、携帯では画面スペースを考慮して設定無し）
	,sh_shiire_f			varchar(50)		NOT NULL				-- 仕入先フラグ　k_bnetは株式会社ビーネット、
	,sh_day					varchar(30)								-- データ登録日付　2008-02-15のフォーマット
	,view					varchar(10)								-- データを非表示、表示を切り替えるフラグ、「null」で非表示、「on」で表示　画像の転送が完了してからフラグを立てる

	,PRIMARY KEY(shouhin_id)

)

-- 財布　商品テーブル

drop table saifu_t

CREATE TABLE saifu_t(

	shouhin_id				varchar(100)	NOT NULL				-- 商品コード
	,color					varchar(100)	NOT NULL				-- 色　全角文字で色を表示　例:ブラック　no は指定無しと定義　※ これは時計では定義されていない項目
	,sh_name				varchar(100)	NOT NULL				-- メーカー名、表示する一般名
	,sh_name_full			varchar(250)	NOT NULL				-- 商品名(フル)
	,sh_maker				varchar(100)							-- メーカー名、メーカー・コード　処理上と表示にも使用
	,sh_sankou_joudai		int										-- 形状データ　1は長財布　2は短財布 4はコインケース
	,sh_suishou_kakaku		int										-- 推奨売価　問屋推奨価格
	,sh_hanbai_kakaku		int				NOT NULL				-- 販売価格　サイト表示価格
	,sh_shire_kakaku		int				NOT NULL				-- 仕入れ価格
	,sh_setsumei			text									-- 商品説明文
	,sh_size				varchar(250)							-- サイズ
	,sh_sozai				varchar(250)							-- 素材
	,sh_shiyou				text									-- 仕様
	,sh_fuzoku				text									-- 付属品
	,sh_hoshou				varchar(100)							-- 保証期間
	,sh_sankou_kakaku		varchar(250)							-- 参考価格
	,sh_gazou_pc_1			varchar(100)							-- 商品画像-1リスト用(PC)
	,sh_gazou_pc_2			varchar(100)							-- 商品画像-2(PC)
	,sh_gazou_pc_3			varchar(100)							-- 商品画像-3(PC)
	,sh_gazou_pc_4			varchar(100)							-- 商品画像-4(PC)
	,sh_gazou_kt_1			varchar(100)							-- 商品画像-1(KT)
	,sh_gazou_kt_2			varchar(100)							-- 商品画像-2(KT)
	,sh_gazou_kt_3			varchar(100)							-- 商品画像-3(KT)
	,sh_zaiko_f				varchar(4)		NOT NULL	default 1	-- 在庫フラグ　0で在庫無しで画面表示、1で在庫有り、2で在庫無しで画面表示無し、3で在庫残り僅か
	,sh_osusume_f			varchar(4)		NOT NULL	default 0	-- お勧め商品　0でお勧め無し、1でパソコン、2でパソコン、携帯共に（現在、携帯では画面スペースを考慮して設定無し）
	,sh_shiire_f			varchar(50)		NOT NULL				-- 仕入先フラグ　k_bnetは株式会社ビーネット、
	,sh_day					varchar(30)								-- データ登録日付　2008-02-15のフォーマット
	,view					varchar(10)								-- データを非表示、表示を切り替えるフラグ、「null」で非表示、「on」で表示　画像の転送が完了してからフラグを立てる

	,PRIMARY KEY(shouhin_id,color)

)

-- B NET 時計、財布以外の商品　商品テーブル

drop table all_b_etc_t

CREATE TABLE all_b_etc_t(

	shouhin_id				varchar(100)	NOT NULL				-- 商品コード
	,ca						varchar(100)	NOT NULL				-- トップ・カテゴリ　
	,color					varchar(100)							-- サブ・カテゴリ 色
	,size					varchar(100)							-- サブ・カテゴリ サイズ
	,type					varchar(100)							-- サブ・カテゴリ タイプ
	,sh_raping				int				NOT NULL				-- ラッピングの可否 可は1、否は0
	,sh_name				varchar(100)	NOT NULL				-- メーカー名、表示する一般名
	,sh_name_full			varchar(250)	NOT NULL				-- 商品名(フル)
	,sh_maker				varchar(100)							-- メーカー名、メーカー・コード　処理上と表示にも使用
	,sh_sankou_joudai		int										-- 未定
	,sh_suishou_kakaku		int										-- 推奨売価　問屋推奨価格
	,sh_hanbai_kakaku		int				NOT NULL				-- 販売価格　サイト表示価格
	,sh_shire_kakaku		int				NOT NULL				-- 仕入れ価格
	,sh_setsumei			text									-- 商品説明文
	,sh_size				varchar(250)							-- サイズ
	,sh_sozai				varchar(250)							-- 素材
	,sh_shiyou				text									-- 仕様
	,sh_fuzoku				text									-- 付属品
	,sh_hoshou				varchar(100)							-- 保証期間
	,sh_sankou_kakaku		varchar(250)							-- 参考価格
	,sh_gazou_pc_1			varchar(100)							-- 商品画像-1リスト用(PC)
	,sh_gazou_pc_2			varchar(100)							-- 商品画像-2(PC)
	,sh_gazou_pc_3			varchar(100)							-- 商品画像-3(PC)
	,sh_gazou_pc_4			varchar(100)							-- 商品画像-4(PC)
	,sh_gazou_kt_1			varchar(100)							-- 商品画像-1(KT)
	,sh_gazou_kt_2			varchar(100)							-- 商品画像-2(KT)
	,sh_gazou_kt_3			varchar(100)							-- 商品画像-3(KT)
	,sh_zaiko_f				varchar(4)		NOT NULL	default 1	-- 在庫フラグ　0で在庫無しで画面表示、1で在庫有り、2で在庫無しで画面表示無し、3で在庫残り僅か
	,sh_osusume_f			varchar(4)		NOT NULL	default 0	-- お勧め商品　0でお勧め無し、1でパソコン、2でパソコン、携帯共に（現在、携帯では画面スペースを考慮して設定無し）
	,sh_shiire_f			varchar(50)		NOT NULL				-- 仕入先フラグ　k_bnetは株式会社ビーネット、
	,sh_day					varchar(30)								-- データ登録日付　2008-02-15のフォーマット
	,view					varchar(10)								-- データを非表示、表示を切り替えるフラグ、「null」で非表示、「on」で表示　画像の転送が完了してからフラグを立てる

	,PRIMARY KEY (shouhin_id , color , size , type )

)


-- 顧客データ

drop table kokyaku_t

CREATE TABLE kokyaku_t(

	kokyaku_id			varchar(100)	NOT NULL	-- 顧客コード メールアドレス
	,kk_pass			varchar(100)	NOT NULL	-- パスワード
	,kk_name			varchar(250)	NOT NULL	-- 名前
	,kk_furigana		varchar(250)				-- フリガナ
	,kk_mail			text			NOT NULL	-- メールアドレス、インターネット外の注文はno_mailとして残す
	,kk_yubin			varchar(100)				-- 郵便番号
	,kk_todoufuken		varchar(100)	NOT NULL	-- 都道府県
	,kk_adress			text			NOT NULL	-- 住所
	,kk_tel				varchar(100)	NOT NULL	-- 電話番号
	,kk_keitai			varchar(100)				-- 携帯番号
	,kk_kibou			varchar(100)	NOT NULL	-- 配達希望日
	,kk_time_f			varchar(100)	NOT NULL	-- 配達時間を指定するか
	,kk_time_shitei_f	varchar(100)				-- 配達で指定された時間帯
	,kk_renraku			text						-- 連絡事項
	,kk_od_name			varchar(250)				-- お届け先-名前
	,kk_od_yubin		varchar(100)				-- お届け先-郵便番号
	,kk_od_todoufuken	varchar(100)				-- お届け先-都道府県
	,kk_od_adress		text						-- お届け先-住所
	,kk_od_tel			varchar(100)				-- お届け先-電話番号

	,PRIMARY KEY(kokyaku_id)

)


-- 腕時計商品カテゴリー

drop table ca_shouhin

CREATE TABLE ca_shouhin(

	sh_name		varchar(200)		NOT NULL	-- 
	,sh_maker	varchar(200)		NOT NULL	-- 

	,PRIMARY KEY(sh_name)

)



-- 販売履歴データ

drop table rireki_t

CREATE TABLE rireki_t(

	rireki_id		SERIAL			NOT NULL	-- 販売履歴コード
	,rr_all			text			NOT NULL	-- 注文メール全文
	,rr_tehai_f		varchar(20)		NOT NULL	-- 手配結果
	,rr_saishu_f	varchar(20)		NOT NULL	-- 最終結果
	,rr_kubun_f		varchar(10)					-- 注文区分、パソコンはpc、携帯はkt、ファックスはfx、電話はte、郵送はysこれは手入力とする

	,PRIMARY KEY(rireki_id)

)

-- 全サイト共通メッセージ 時計、財布でトップ・ページ頭に出す文章

drop TABLE all_item_mess_t

CREATE TABLE all_item_mess_t(

	item_mess_id		SERIAL			NOT NULL	-- 全商品数メッセージID
	,ms_1				text			NOT NULL	-- メッセージ

	,PRIMARY KEY(item_mess_id)

)

-- 各サイトのメッセージ格納テーブル 分散しているメッセージのテーブルをこちらに集約する。トップ・ページ頭に出す文章

drop TABLE all_site_mess_t

CREATE TABLE all_site_mess_t(

	domain		varchar(100)	NOT NULL	-- ドメイン名を主キーとする
	,ms_1		text						-- メッセージ
	,ms_2		text						-- メッセージ
	,ms_3		text						-- メッセージ

	,PRIMARY KEY(domain)

)

-- 全サイト共通 申し込みページのお届け日時情報　ゴールデンウィーク、夏期休暇、年末年始に関して

drop TABLE all_haitasu_day_t

CREATE TABLE all_haitasu_day_t(

	item_mess_id		SERIAL			NOT NULL	-- 全商品数メッセージID
	,ms_1				text			NOT NULL	-- メッセージ

	,PRIMARY KEY(item_mess_id)

)

-- all_haitasu_day_t all_item_mess_t に反映するデータを格納

drop TABLE all_haitasu_item_t

CREATE TABLE all_haitasu_item_t(

	item_mess_id		SERIAL			NOT NULL	-- 全商品数メッセージID
	,ms_1				text			NOT NULL	-- メッセージ
	,ms_2				text			NOT NULL	-- メッセージ
	,ms_3				text			NOT NULL	-- メッセージ

	,PRIMARY KEY(item_mess_id)

)

-- 各ページに出している文章

drop TABLE all_page_t

CREATE TABLE all_page_t(

	page_id		varchar			NOT NULL	-- ページ名、ファイル名
	,ms_1		text						-- 文章
	,bikou		text						-- 挿入されている場所の説明

	,PRIMARY KEY(page_id)

)


-- MENS 携帯ブログ　データ

drop TABLE k_m_blog_t

CREATE TABLE k_m_blog_t(

	blog_id				int				NOT NULL	-- メッセージID
	,subject			varchar(50)		NOT NULL	-- 日付
	,message			text			NOT NULL	-- メッセージ文面

	,PRIMARY KEY(blog_id)

)

-- GSHOCK 携帯ブログ　データ

drop TABLE k_g_blog_t

CREATE TABLE k_g_blog_t(

	blog_id				int				NOT NULL	-- メッセージID
	,subject			varchar(50)		NOT NULL	-- 日付
	,message			text			NOT NULL	-- メッセージ文面

	,PRIMARY KEY(blog_id)

)

-- お財布ねっと 携帯ブログ　データ

drop TABLE k_s_blog_t

CREATE TABLE k_s_blog_t(

	blog_id				int				NOT NULL	-- メッセージID
	,subject			varchar(50)		NOT NULL	-- 日付
	,message			text			NOT NULL	-- メッセージ文面

	,PRIMARY KEY(blog_id)

)

-- アクセス・アンケート収集テーブル

drop table access_t

CREATE TABLE access_t(

	access_id	varchar(100)	NOT NULL	-- 主キー、各サイト判定
	,one			int			NOT NULL	-- 初回訪問の訪問人数
	,two			int			NOT NULL	-- 2回目の訪問人数
	,three_up	int				NOT NULL	-- 3回以上の訪問人数

	,PRIMARY KEY(access_id)

)


-- 送料区分金額

drop table souryou_t

CREATE TABLE souryou_t(

	souryou_id			SERIAL		NOT NULL	-- 連番
	,kubun_kingaku		int			NOT NULL	-- 送料の区分金額　***円以上で無料、***円未満で送料がかかる
	,souryou_kingaku	int			NOT NULL	-- 実際の送料

	,PRIMARY KEY(souryou_id)

)

-- 3万円以下、離島、沖縄送料

drop table ritou_okinawa_3_t

CREATE TABLE ritou_okinawa_3_t(

	ritou_okinawa_3_id	SERIAL		NOT NULL	-- 連番
	,kubun_kingaku		int			NOT NULL	-- 送料の区分金額　***円以上で無料、***円未満で送料がかかる
	,souryou_kingaku	int			NOT NULL	-- 実際の送料

	,PRIMARY KEY(ritou_okinawa_3_id)

)


--　代引き手数料

drop tqble daibiki_t

CREATE TABLE daibiki_t(

	daibiki_id			SERIAL		NOT NULL	-- 連番
	,daibiki_kingaku		int			NOT NULL	-- 代引き手数料

	,PRIMARY KEY(daibiki_id)

)

-- 初期不良設定日

drop table shokifuryou_t

CREATE TABLE shokifuryou_t(

	shokifuryou_id			SERIAL		NOT NULL	-- 連番
	,shokifuryou_day		int			NOT NULL	-- 初期不良設定日数

	,PRIMARY KEY(shokifuryou_id)

)

-- 配達に必要な最低日数

drop table otodoke_day_t

CREATE TABLE otodoke_day_t(

	otodoke_day_id			SERIAL		NOT NULL	-- 連番
	,otodoke_day		int			NOT NULL	-- お届けに必要な最低日数

	,PRIMARY KEY(otodoke_day_id)

)

-- 入金調整テーブル

drop table nyukin_chousei_t

CREATE TABLE nyukin_chousei_t(

	day_id			varchar(50)		NOT NULL	-- 2008-10-10 のフォーマットの年月日
	,nyukin_in		int							-- 前月からの入金額　　	プラス分
	,nyukin_out		int							-- 翌月への持ち越し額	マイナス分

	,PRIMARY KEY(day_id)

)

----------------------------------------------------------------------------------------------------

--  時計 セッション・データ

drop table m_seesion_t

CREATE TABLE m_seesion_t(

	shukei_id		SERIAL			NOT NULL	-- 連番
	,seesion_id		varchar(250)	NOT NULL	-- セッションID
	,shouhin_id		varchar(200)	NOT NULL	-- 商品コード
	,suryou			int				NOT NULL	-- 数量
	,input_date		varchar(50)		NOT NULL	-- 格納日時

	,PRIMARY KEY(shukei_id)

)

-- 財布 セッション・データ

drop table s_seesion_t

CREATE TABLE s_seesion_t(

	shukei_id		SERIAL			NOT NULL	-- 連番
	,seesion_id		varchar(250)	NOT NULL	-- セッションID
	,shouhin_id		varchar(200)	NOT NULL	-- 商品コード
	,color_id		varchar(100)	NOT NULL	-- カラータイプ
	,suryou			int				NOT NULL	-- 数量
	,input_date		varchar(50)		NOT NULL	-- 格納日時

	,PRIMARY KEY(shukei_id)

)



--my-shop.msweb.biz  セッション・データ

drop table ms_seesion_t

CREATE TABLE ms_seesion_t(

	shukei_id		SERIAL			NOT NULL	-- 連番
	,seesion_id		varchar(250)	NOT NULL	-- セッションID
	,shouhin_id		varchar(200)	NOT NULL	-- 商品コード
	,color_id		varchar(100)	NOT NULL	-- カラー
	,size_id		varchar(100)	NOT NULL	-- サイズ
	,suryou			int				NOT NULL	-- 数量
	,input_date		varchar(50)		NOT NULL	-- 格納日時

	,PRIMARY KEY(shukei_id)

)





