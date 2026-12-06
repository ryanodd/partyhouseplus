if (disableAll)
{
    image_speed = 0;
    exit;
}
else
{
    image_speed = 0.1;
}

event_inherited();
timer++;

if (state == STATE_APPEAR)
{
    image_speed = 0.1;
    
    if (scrAnimationOver())
    {
        state = STATE_BURN;
        sprite_index = s42_RingBurn;
    }
}

if (state == STATE_BURN)
{
    image_speed = 0.15;
    burnTimer++;
    
    if (burnTimer >= 48)
    {
        state = STATE_READY;
        sprite_index = s42_Ring;
    }
}
