muteBGM();

with (o47_Control)
    scrSfx(soundBossExplode, 80);

death = 1;
mask_index = s47_NoMask;
xsp = 0;
ysp = 0;
ugrav = 0;

with (o47_BouncyBalls)
    destroyOnScreenClear = true;

scr47CleanHazard();
alarm[5] = 1;
