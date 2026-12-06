if (blink > 0)
    blink--;

if (invincibility > 0)
{
    invincibility--;
}
else if (invincibility < 0)
{
    hspeed = 0;
    vspeed = 0;
    speed = 0;
    var _onScreen = scrOnScreenEx(max(32, sprite_width, sprite_height));
    
    if (!_onScreen && o10_Game.boss == -4)
        invincibility++;
    else
        invincibility = min(invincibility + 1, -120);
    
    if (invincibility >= 0 && !_onScreen)
    {
        if (!boss)
            hp = hpMax;
        
        state = 0;
        bump = 0;
        stun = 0;
        visible = true;
        
        if (object_index == o10_eMorayHead)
        {
            var _px = path_get_point_x(myPath, myPathCurrPoint);
            var _py = path_get_point_y(myPath, myPathCurrPoint);
            x = _px;
            y = _py;
            xstart = x;
            ystart = y;
            var prevSeg = instance_create(x, y, o10_eMorayBody);
            prevSeg.target = id;
            
            for (var i = 0; i < 8; i++)
            {
                bodySegs[i] = prevSeg;
                
                with (instance_create(x, y, o10_eMorayBody))
                {
                    if (i == 6 || i == 7)
                    {
                        sprite_index = s10_MorayTail;
                        image_index = i - 5;
                    }
                    
                    depth = 202 + i;
                    target = prevSeg;
                    prevSeg = id;
                    segNum = i + 1;
                }
            }
        }
    }
    else
    {
        instance_deactivate_object(id);
    }
}
