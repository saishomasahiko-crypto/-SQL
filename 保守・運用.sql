#### 販売価格に誤って仕入れ価格を入れてしまったか、又は何らかのミスで仕入れ価格が販売価格よりも大きい場合のチェック、0で異常無し
#### 仕入れ価格は画面に出ないので異常値があっても問題ない

select count(*) from all_shouhin_t where ( sh_hanbai_kakaku = sh_shire_kakaku or sh_hanbai_kakaku < sh_shire_kakaku )

#### 在庫が有り、販売価格が*****円以下でありながら、*****円以上の利益がある商品をメーカーでソートして一覧を見る

select * from all_shouhin_t where  ( sh_hanbai_kakaku  >  sh_shire_kakaku + 4400 ) and ( sh_hanbai_kakaku < 21000 ) and sh_zaiko_f = 1 order by sh_hanbai_kakaku  limit 30

#### 統合商品テーブルのブランド名の重複チェック
SELECT DISTINCT sh_name,sh_maker FROM all_shouhin_t order by sh_maker

#### 月の利益算出
select sum(rieki) from rireki_t where chumon_day like '2008-08%'

psql cart < /usr/local/src/cart.sql

#### コグで在庫のある商品の見出し、商品説明を更新する処理
UPDATE
    all_shouhin_t
SET
    sh_setsumei = '★★★ COGU コグ ★★★<br>１９５６年イタリア生まれのＣｏｓｉｍｏ　Ｇ.Ｌｕｄｏｌｆは資産家と言う恵まれた環境の中で芸術的な感性を身につけたデザイナーです。歴史と伝統、そして革新的なアートを作り出すイタリア人らしい審美眼を持ち、高級皮革製品店「House of Florence」ではビジネスの手腕を発揮。フローレンスに自身の立ち上げたブランド「ＣＯＧＵ」を発表し、House of Florenceより派生したブランドとして話題を集めました。'
WHERE
    sh_maker = 'COGU' AND
    sh_zaiko_f = '1'


#### CONVERSEから商品名でサイズが抜けているデータを抽出
SELECT
    shouhin_id,
    ca,
    sh_name_full,
    sh_size
FROM
    all_b_etc_t
WHERE
    (ca = '08_01_sk' and sh_maker = 'CONVERSE') AND
    ( sh_name_full not ilike '%ｃｍ%' and sh_name_full not ilike '%cm%') limit 10


#### あるカテゴリーで必要な文字列が含まれていないレコードを抽出する
select * from all_b_etc_t where ca = '11_03_ks' and sh_name_full not like '%香水%'