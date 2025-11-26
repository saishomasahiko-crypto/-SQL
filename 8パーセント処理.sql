-- ************************　以下、販売価格 消費税変更　************************

-- update all_shouhin_t set sh_hanbai_kakaku = floor(( sh_hanbai_kakaku / 1.05 ) * 1.08 ) -- all_shouhin_tの販売価格を5%から8%に変更

-- update saifu_t set sh_hanbai_kakaku = floor(( sh_hanbai_kakaku / 1.05 ) * 1.08 ) -- saifu_tの販売価格を5%から8%に変更

-- update all_b_etc_t set sh_hanbai_kakaku = floor(( sh_hanbai_kakaku / 1.05 ) * 1.08 ) -- all_b_etc_tの販売価格を5%から8%に変更

-- ************************　処理したsh_hanbai_kakakuをsh_suishou_kakakuに挿入する　以後のデータ比較を容易にするため

-- update all_shouhin_t set sh_suishou_kakaku = sh_hanbai_kakaku -- all_shouhin_t

-- update saifu_t set sh_suishou_kakaku = sh_hanbai_kakaku -- saifu_t

-- update all_b_etc_t set sh_suishou_kakaku = sh_hanbai_kakaku -- all_b_etc_t

-- ************************　販売価格の1円台切捨て処理 上代価格は支払いでは無いので1円台が出ても問題なし************************

-- ************ sh_hanbai_kakaku

-- update all_shouhin_t set sh_hanbai_kakaku = trunc(sh_hanbai_kakaku,-1) -- all_shouhin_t 

-- update saifu_t set sh_hanbai_kakaku = trunc(sh_hanbai_kakaku,-1) -- saifu_t 

-- update all_b_etc_t set sh_hanbai_kakaku = trunc(sh_hanbai_kakaku,-1) -- all_b_etc_t 

-- ************ sh_suishou_kakaku

-- update all_shouhin_t set sh_suishou_kakaku = trunc(sh_suishou_kakaku,-1) -- all_shouhin_t

-- update saifu_t set sh_suishou_kakaku = trunc(sh_suishou_kakaku,-1) -- saifu_t

-- update all_b_etc_t set sh_suishou_kakaku = trunc(sh_suishou_kakaku,-1) -- all_b_etc_t





-- ************************　以下、上代価格　消費税変更　************************

-- all_shouhin_tの上代価格を5%から8%に変更
-- update all_shouhin_t set sh_sankou_kakaku = floor(( CAST(sh_sankou_kakaku AS int) / 1.05 ) * 1.08 ) where sh_sankou_kakaku != 'オープンプライス' 

-- saifu_tの上代価格を5%から8%に変更
-- update saifu_t set sh_sankou_kakaku = floor(( CAST(sh_sankou_kakaku AS int) / 1.05 ) * 1.08 ) where sh_sankou_kakaku != 'オープンプライス' 

-- all_b_etc_tの上代価格を5%から8%に変更
-- update all_b_etc_t set sh_sankou_kakaku = floor(( CAST(sh_sankou_kakaku AS int) / 1.05 ) * 1.08 ) where sh_sankou_kakaku != 'オープンプライス' 
