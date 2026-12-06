with (o09__Game)
{
    bgmTrig = false;
    bgmDelay = 60;
    scrSfx(soundTableSmash, 80);
    shakeCount = 10;
    shakeY = 2;
    alarm[3] = 1;
}

scr09_ShakeItems(x, y, 96);

for (var i = 0; i < 8; i++)
    obj = instance_create(x + rand(0, 96), y + rand(32, 96), o09_iWoodPiece);

for (var i = 0; i < 8; i++)
    obj = instance_create(x + 96 + rand(0, 96), y + rand(32, 96), o09_iWoodPiece);

var obj = instance_create(x + 96, y + 64 + 20, o09_eSmeck);

with (obj)
{
    z = 0;
    scr09_SetAnim(UnknownEnum.Value_9, 19, 19, -1);
    speed = 0;
    chargeCount = chargeCountMax;
    moveCount = 120;
    state = 403;
    
    with (o09__Game)
    {
        shakeCount = 10;
        shakeY = 2;
        alarm[3] = 1;
    }
}

instance_destroy();

enum UnknownEnum
{
    Value_9 = 9
}
