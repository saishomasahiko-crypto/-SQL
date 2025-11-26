-- リナックス・コマンド・テーブル

Create Table linux_t(						

	linux_id	SERIAL	NOT NULL			-- 主キー

	,name		VARCHAR(250)	NOT NULL	-- コマンド名

	,category	VARCHAR(100)				-- カテゴリ

	,setsumei	text			NOT NULL	-- 説明

	,koubun		text						-- 構文

	,option		text						-- オプション

	,s_setsumei	text						-- 詳細説明

	,shiyou_rei	text						-- 使用例

  	,PRIMARY KEY ( linux_id )				-- 

);


