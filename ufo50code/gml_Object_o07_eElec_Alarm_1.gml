if (scrOnScreenEx(16))
{
    with (o07__Game)
    {
        if (state == UnknownEnum.Value_0)
            scrSfx(soundEnemyZap, 50, false, false);
    }
}

sprite_index = s07_eElec;
damage = 30;
alarm[0] = 240;

enum UnknownEnum
{
    Value_0
}
