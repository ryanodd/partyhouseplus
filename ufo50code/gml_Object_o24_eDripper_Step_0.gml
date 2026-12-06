if (activeState == STATE_INACTIVE)
    exit;

if (state == 0)
{
    if (t++ >= 20)
    {
        t = 0;
        
        if (r > 0)
            r--;
        
        if (scrIRandomRange(0, r) == 0)
        {
            invincible = 0;
            r = 12;
            instance_create(x, y + 12, o24_eBullet12);
            image_index = 0;
            state = 1;
        }
    }
}
else if (state == 1)
{
    if (t++ >= 120)
    {
        t = 0;
        invincible = 2;
        image_index = 1;
        state = 0;
    }
}
