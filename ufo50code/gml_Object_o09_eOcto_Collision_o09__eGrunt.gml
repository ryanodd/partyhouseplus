if (other.animState == UnknownEnum.Value_15 && other.z > 0 && other.hspeed != 0 && (state == 0 || state == 1 || state == 2))
{
    with (o09__Game)
        scrSfx(soundOctoDamage, 70, false, false);
    
    scr09_CreatePow(other.x, other.y - other.z);
    hp -= 1;
    state = 10;
    hspeed = 4;
}

enum UnknownEnum
{
    Value_15 = 15
}
