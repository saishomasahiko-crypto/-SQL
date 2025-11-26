
-- sh_sankou_kakaku ‚©‚ç(Å\)‚Ì•¶š‚ğˆêŠ‡‚Åæ‚èœ‚­
update all_shouhin_t set sh_sankou_kakaku = rtrim(sh_sankou_kakaku , '\(Å\)')

-- sh_sankou_kakaku ‚©‚ç','‚Ì•¶š‚ğˆêŠ‡‚Åæ‚èœ‚­
update all_shouhin_t set sh_sankou_kakaku = translate(sh_sankou_kakaku , ',' , '')

		