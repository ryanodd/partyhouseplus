if (o07__Game.hp > 0 && sprite_index != s07_pRespawn && blink == 0 && o07__Game.modSlot[0] != 2 && o07__Game.state == 0 && !instance_exists(oTextBox))
{
    with (oTextBox)
        instance_destroy();
    
    with (o07__Game)
    {
        if (!debugOn)
            hp--;
    }
    
    with (instance_create(scrIRandomRange(x - 8, x + 8), scrIRandomRange(y - 16, y + 8), oFxDummy))
    {
        sprite_index = s07_HeatRoomFlame;
        vspeed = -0.5;
        hspeed = 0.2;
        image_speed = 0.2;
        flickerMode = true;
    }
    
    if (o07__Game.hp > 0)
    {
        with (o07__Game)
        {
            if ((hp % 5) == 0)
                scrSfx(soundHeatDamage, 40, false, false);
        }
        
        blink = 30;
        alarm[11] = 1;
    }
    else
    {
        scr07_PlayerDie(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108, 1);
    }
}
