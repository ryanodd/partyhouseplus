muteBGM();

with (o47_Control)
    scrSfx(soundBossExplode, 80);

death = 1;
mask_index = s47_NoMask;

with (oPlayer)
    noControl = true;

with (o47_Tentacle)
    instance_destroy();

scr47CleanHazard();
alarm[0] = -1;
alarm[1] = -1;
alarm[2] = -1;
alarm[5] = 1;
