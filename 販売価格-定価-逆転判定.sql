select * from all_shouhin_t where sh_sankou_kakaku != 'オープンプライス' and ( sh_hanbai_kakaku > cast(sh_sankou_kakaku AS int))

select * from all_b_etc_t where sh_sankou_kakaku != 'オープンプライス' and ( sh_hanbai_kakaku > cast(sh_sankou_kakaku AS int))

select * from saifu_t where sh_sankou_kakaku != 'オープンプライス' and ( sh_hanbai_kakaku > cast(sh_sankou_kakaku AS int))


