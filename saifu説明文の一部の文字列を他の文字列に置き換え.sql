UPDATE
    saifu_t
SET
    sh_setsumei = REPLACE ( sh_setsumei , 'このシリーズでは一番メリハリの利いた' , 'パンティオン(PANTHEON)のこのシリーズでは一番メリハリの利いた')
WHERE
    sh_name = 'パンティオン' 

--and sh_day = '2015-11-28'

