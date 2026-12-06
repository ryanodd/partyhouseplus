muteBGM();
scrSfx(soundTransition, 80);

if (instance_exists(oGame))
    oGame.fadeOut = true;

sector = 10;
genCount = 0;
subwayShake = 0;
scr09_StoreWeapons();
