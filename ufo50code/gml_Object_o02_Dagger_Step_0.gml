if (moveDirection == UP)
    y -= 6;

if (moveDirection == DOWN)
    y += 6;

var target;

if (team == RED)
    target = instance_place(x, y, o02__UnitBlue);
else if (team == BLUE)
    target = instance_place(x, y, o02__UnitRed);

if (verify(target))
{
    with (shooter)
        scr02_DoDamage(target, false);
    
    instance_destroy();
    var _stabSprite;
    
    if (team == RED)
        _stabSprite = s02_DaggerDisappear;
    else
        _stabSprite = s02_DaggerDisappearB;
    
    if (moveDirection == DOWN)
    {
        target.stabbedAboveFX = scrFX(_stabSprite, 0.1, x, y);
        
        with (target.stabbedAboveFX)
        {
            y += 6;
            image_yscale = -1;
        }
    }
    else
    {
        target.stabbedBelowFX = scrFX(_stabSprite, 0.1, x, y);
        
        with (target.stabbedBelowFX)
            y -= 6;
    }
}

if (y < -32)
    instance_destroy();

if (y > 216)
    instance_destroy();

if (team == RED)
    sprite_index = s02_Dagger;
else if (team == BLUE)
    sprite_index = s02_DaggerB;
