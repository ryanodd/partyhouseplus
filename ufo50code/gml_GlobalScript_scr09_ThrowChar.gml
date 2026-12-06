function scr09_ThrowChar(arg0, arg1, arg2, arg3)
{
    var _damage = arg0;
    var _hspeed = arg1;
    var _zvel = arg2;
    var _flaming = arg3;
    
    if (_flaming)
    {
        with (o09__Game)
            scrSfx(soundIgnite[scrIRandom(2)], 50, false, false);
        
        scr09_SetAnim(UnknownEnum.Value_15, 20, 21, 10);
    }
    else
    {
        scr09_SetAnim(UnknownEnum.Value_15, 17, 17, -1);
    }
    
    hp -= _damage;
    hspeed = _hspeed;
    zVel = _zvel;
    stunCount = 0;
    image_speed = 0.1;
    vspeed = 0;
    
    if (z < 4)
        z = 4;
    
    if (hp <= 0)
    {
        floorCount = floorCountDead;
        alarm[11] = blinkTime;
    }
    else
    {
        floorCount = floorCountHurt;
    }
    
    if (hspeed < 0)
        faceLeft = false;
    else
        faceLeft = true;
}

enum UnknownEnum
{
    Value_15 = 15
}
