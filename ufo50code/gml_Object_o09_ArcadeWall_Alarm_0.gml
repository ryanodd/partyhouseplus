if (!instance_exists(o09__Game))
    exit;

type += 1;

if (type < 3)
{
    with (o09__Game)
        scrSfx(soundWallSmashA, 80);
}
else
{
    with (o09__Game)
        scrSfx(soundWallSmashB, 82);
}

o09__Game.shakeCount = 10 * type;

with (o09__Game)
{
    shakeY = 2;
    alarm[3] = 1;
}

if (type < 3)
{
    alarm[0] = 120;
}
else
{
    obj = instance_create(x + 72, y + 128, o09_eOgre);
    obj.faceLeft = true;
    obj.state = 402;
}
