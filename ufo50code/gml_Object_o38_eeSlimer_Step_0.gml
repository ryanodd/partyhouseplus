event_inherited();

if (!active)
    exit;

if (life == -1)
{
    if (tInit++ >= 30)
    {
        life = 1;
        damageValue = 2;
    }
}

if (state == 0)
{
    if (t++ >= tMod)
    {
        t = 0;
        
        if (tMod == 3)
            tMod = 10;
        else
            tMod = 3;
        
        image_index++;
        
        if (image_index > 3)
            image_index -= 4;
        
        if (place_meeting(x + (2 * face), y, oBlockPar))
            face *= -1;
        
        x += (face * 4);
        
        if (!place_meeting(x, y + 1, oBlockPar) && !place_meeting(x, y + 1, oCliff))
        {
            sprite_index = s38_eeSlimerDrop;
            ysp = 0;
            yy = y;
            face = scrChoose(-1, 1);
            state = 1;
        }
    }
}
else if (state == 1)
{
    if (tHold < 15)
        tHold++;
    else
        ysp = min(ysp + 0.05, 3);
    
    var jumptest = scrMovGrav(ysp);
    
    if (jumptest == 2)
    {
        sprite_index = s38_eeSlimer;
        image_index = 0;
        tMod = 10;
        tHold = 0;
        state = 0;
    }
}

if (x < (camera_get_view_x(view_get_camera(0)) - 24) || x > (camera_get_view_x(view_get_camera(0)) + 384 + 24))
    instance_destroy();
