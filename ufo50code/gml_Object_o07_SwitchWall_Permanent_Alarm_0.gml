if (scr07_CheckEnemyFreeze(false, false, false) || (verify(o07__Game) && o07__Game.state == UnknownEnum.Value_1))
{
    alarm[0] = 10;
    exit;
}

if (scrOnScreenEx(32))
{
    with (o07__Game)
        scrSfx(soundWallClear, 70, false, false);
}

alarm[1] = 1;
alarm[0] = 5;
instance_deactivate_object(id);
instance_create(x + 8, y + 8, oFX_CloudPuff);

with (o07_SwitchWall_Permanent)
{
    if (abs(x - other.x) <= 16 && abs(y - other.y) <= 16)
        active = false;
}

enum UnknownEnum
{
    Value_1 = 1
}
