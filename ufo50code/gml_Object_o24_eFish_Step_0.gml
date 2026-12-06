if (activeState == STATE_INACTIVE)
    exit;

if (activeState == STATE_FROZEN)
    exit;

if (state == 0)
{
    var xt = x + (xTrig * 16);
    var yt = y + (yTrig * 16);
    var p = collision_rectangle(xt - 24, yt - 24, xt + 24, yt + 24, oPlayer, 0, 0);
    
    if (verify(p) && global.g24_deaths >= 1)
    {
        with (o24_Mas)
            scrSfx(soundFishEmerge, 55);
        
        if (p.x < x)
            face = -1;
        
        xsp = face * 0.4;
        ysp = -3.5;
        invincible = 0;
        dangerous = true;
        soulDestroy = true;
        image_index = 0;
        depth = -10;
        
        repeat (3)
            instance_create(x + scrIRandomRange(-8, 8), y + scrIRandomRange(-8, 8), o24_FxWet);
        
        state = 1;
    }
}
else if (state == 1)
{
    scrMovX(xsp);
    ysp += 0.075;
    yy += ysp;
    
    if (ysp < 0)
    {
        y = ceil(yy);
    }
    else
    {
        y = floor(yy);
        image_index = 1;
        
        if (y >= (camera_get_view_y(view_get_camera(0)) + 216))
            instance_destroy();
    }
}
