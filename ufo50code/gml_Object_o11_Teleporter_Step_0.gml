if (state == 0)
{
    if (place_meeting(x, y, oPlayer))
    {
        scrSfx(sfx_warp00, 75);
        muteBGM();
        
        if (instance_exists(o11_Mas))
            o11_Mas.tBGM = -1;
        
        global.g11_bgmTrig = false;
        
        with (oPlayer)
            instance_destroy();
        
        scr11_activate(1);
        visible = true;
        scrWin(global.GARDEN_WIN);
        state++;
    }
}
else if (state == 1)
{
    if (t++ >= 60)
    {
        t = 0;
        visible = false;
        state++;
    }
}
else if (state == 2)
{
    if (t++ > 60)
    {
        global.g11_level = dest;
        global.g11_transition = 2;
        
        if (instance_exists(o11_Mas))
        {
            o11_Mas.t = 0;
            o11_Mas.state = 11;
        }
        
        instance_destroy();
    }
}
else if (state == 10)
{
    if (t++ >= 30)
    {
        t = 0;
        
        if (x > (camera_get_view_x(view_get_camera(0)) + 192))
            x += 32;
        
        visible = true;
        state++;
    }
}
else if (state == 11)
{
    if (t++ >= 60)
    {
        t = 0;
        scr11_activate(0);
        
        if (instance_exists(o11_Mas))
        {
            with (o11_Mas)
            {
                for (var i = 0; i < global.numPlayers; i++)
                {
                    var p = instance_create(other.x + 8, other.y + 8, o11_Player);
                    p.state = 2;
                    p.skin = i;
                    p.pnum = i;
                    
                    if (p.x > (camera_get_view_x(view_get_camera(0)) + 192))
                        p.face = -1;
                    
                    p.xspeed = p.face * 0.9;
                    p.sprite_index = p.sJump[i];
                    
                    if (i == 1)
                        p.xspeed = 0;
                    
                    if (other.wet)
                    {
                        with (p)
                        {
                            state = 50;
                            xspeed = 0;
                            yspeed = 0.5;
                            image_speed = 0;
                            sprite_index = sSwim[skin];
                        }
                    }
                }
            }
        }
        
        instance_destroy();
    }
}
