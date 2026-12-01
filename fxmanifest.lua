fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'whip_autos_shop'
description 'The WHIPLASH drive-in shop building in Burton, for whip_autos (Whiplash). Map files, and one small client script.'
author '3D Clanker, for Whippy'
version '1.0.1'
whip_updates 'WHIPFX/whip_autos_shop'   -- whip_core checks this repository's releases for a newer version

-- stream/            the shop building, for FiveM Legacy
-- stream_enhanced/   the same, for GTA V Enhanced
--   whiplash_*               the shop, in place of LS Customs Burton
--   *bt1_02*, *ss1_occl_00*  GTA's own map files for this block, changed: no other resource may stream these names
--
-- restarting this resource with players in game crashes their games: restart the whole server instead

files {
    'whiplash_shop_interiorproxies.meta',
    'data/whiplash_shop_timecycle.xml',
}

data_file 'DLC_ITYP_REQUEST' 'stream/whiplash_shop.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/whiplash_shop_ext.ytyp'   -- the roller door
data_file 'INTERIOR_PROXY_ORDER_FILE' 'whiplash_shop_interiorproxies.meta'   -- interior slot 5300
-- the shop's own lighting (timecycle)
data_file 'TIMECYCLEMOD_FILE' 'data/whiplash_shop_timecycle.xml'

-- switches off GTA's LS Customs interior at Burton; hides the roller door's far copy while the real door is there
client_script 'client.lua'
