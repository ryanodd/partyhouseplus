function scr09_HitSound(arg0)
{
    var _type = arg0;
    var _n = scrIRandom(2);
    var _TYPE_NORMAL = 0;
    var _TYPE_FOCUS = 1;
    var _TYPE_TRASHCAN = 2;
    var _TYPE_WOODEN = 3;
    var _TYPE_OBJECT = 4;
    var _TYPE_GUARD = 5;
    
    with (o09__Game)
    {
        if (_type == _TYPE_NORMAL)
            scrSfx(soundHit[_n], 50, false, false);
        else if (_type == _TYPE_FOCUS)
            scrSfx(soundHit[_n], 50);
        else if (_type == _TYPE_TRASHCAN)
            scrSfx(soundHitTrashcan[_n], 50);
        else if (_type == _TYPE_WOODEN)
            scrSfx(soundHitWooden[_n], 50);
        else if (_type == _TYPE_OBJECT)
            scrSfx(soundHitObject[_n], 50, false, false);
        else if (_type == _TYPE_GUARD)
            scrSfx(soundHitGuard, 48);
    }
}
