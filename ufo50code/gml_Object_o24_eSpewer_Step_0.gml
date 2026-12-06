if (!hasBeenInView)
    exit;

if (!scrOnScreenEx(8))
{
    image_index = 0;
    step = 0;
    t = 30;
    state = 0;
    hasBeenInView = false;
}

if (state == 0)
{
    if (t++ >= 90)
    {
        activeState = STATE_ACTIVE;
        t = -16;
        image_index = 1;
        state++;
    }
}
else if (state == 1)
{
    t++;
    
    if (t == 8)
    {
        image_index = 1;
        
        if (step++ >= 6)
        {
            step = 0;
            image_index = 0;
            state = 0;
        }
    }
    else if (t >= 16)
    {
        with (o24_Mas)
            scrSfx(soundSpewerShot, 35);
        
        t = 0;
        var bdir = 90 + (scrIRandomRange(10, 30) * scrChoose(1, -1));
        var bul = instance_create(x, y - 8, o24_eBullet1);
        bul.xsp = lengthdir_x(5, bdir);
        bul.ysp = lengthdir_y(5, bdir);
        image_index = 2;
    }
}
