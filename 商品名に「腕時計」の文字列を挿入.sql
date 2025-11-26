UPDATE
    all_shouhin_t
SET
    sh_name_full = REPLACE(sh_name_full , 'バンビ BAMBI レザーベルト' , 'バンビ BAMBI 腕時計 レザーベルト')
WHERE
    sh_day = '2015-04-01' and sh_name = '腕時計関連用品'
