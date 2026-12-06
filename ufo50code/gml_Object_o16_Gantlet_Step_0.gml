if (state == 0)
{
    var _xview = camera_get_view_x(view_get_camera(0));
    var _yview = camera_get_view_y(view_get_camera(0));
    
    if (scrOnScreenDefined(_xview, _yview, 0) && instance_exists(oPlayer))
    {
        if ((num == 0 && oPlayer.x >= (_xview + 192)) || (num == 1 && oPlayer.x < (_xview + 192)) || (num == 2 && oPlayer.x >= (_xview + 96)))
        {
            scrBGM(bgm16_boss);
            var wall = instance_create(xw, yw, o16_Gantlet);
            wall.state = -1;
            xv = round(_xview / 384) * 384;
            yv = round(_yview / 224) * 224;
            state = 10;
        }
    }
}
else if (state == 10)
{
    if (t++ >= 40)
    {
        t = 0;
        var step2 = (100 * num) + step;
        
        if (iEnm[step2] != -1)
        {
            if (!instance_position(xv + (16 * xEnm[step2]) + 8, yv + (16 * yEnm[step2]) + 8, oEnemy))
            {
                var spawn = instance_create(xv + (16 * xEnm[step2]), yv + (16 * yEnm[step2]), o16_Spawner);
                spawn.enemy = iEnm[step2];
            }
        }
        
        step++;
        
        if (step >= 70)
            state = 20;
    }
}
else if (state == 20)
{
    if (!place_meeting(x - 16, y, oPlayer) && !place_meeting(x + 16, y, oPlayer) && !place_meeting(x, y - 16, oPlayer) && !place_meeting(x, y + 16, oPlayer))
    {
        muteBGM();
        
        with (o16_Mas)
            scrSfx(soundGantletDoorOpen, 60);
        
        instance_destroy();
    }
}
