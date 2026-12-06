if (activeState == STATE_FROZEN)
    exit;

if (activeState == STATE_INACTIVE)
{
    if (y >= (camera_get_view_y(view_get_camera(0)) - 16))
        activeState = STATE_ACTIVE;
    else
        exit;
}

if (!soulDestroy)
{
    if (scrOnScreenEx(24))
        soulDestroy = true;
}

if (state == 0)
{
    if (verify(oPlayer))
    {
        if (oPlayer.x < x)
            face = -1;
        else
            face = 1;
    }
    
    if (t++ >= 120)
    {
        t = 0;
        invincible = 0;
        image_index = 1;
        state = 1;
    }
}
else if (state == 1)
{
    if (t++ == 10)
    {
        t = 0;
        var bul = instance_create(x + (20 * face), y - 4, o24_eBullet4);
        bul.face = face;
        image_index = 2;
        state = 2;
    }
}
else if (state == 2)
{
    if (t++ == 20)
    {
        t = 0;
        image_index = 0;
        invincible = 1;
        state = 0;
    }
}

if (x < (camera_get_view_x(view_get_camera(0)) - 128))
    instance_destroy();
