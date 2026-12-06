muteBGM();

with (o47_Control)
    scrSfx(soundBossExplode, 80);

death = 1;
mask_index = s47_NoMask;
xsp = 0;
ysp = 0;
ugrav = 0;
image_index = 5;

if (verify(o47_Control))
    o47_Control.moonfaceindex = 12;

scr47CleanHazard();
alarm[5] = 1;
