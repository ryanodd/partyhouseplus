if (state == 1)
{
    if (y < (o27_WitchMad.y + 32))
    {
        vspeed = 1;
        dir = 1;
    }
    else if (y > (o27_WitchMad.y + 32))
    {
        vspeed = -1;
        dir = 0;
    }
    else
    {
        speed = 0;
        state = 2;
    }
}
else if (state == 2)
{
    if (x < (o27_WitchMad.x - 16))
    {
        hspeed = 1;
        dir = 3;
    }
    else
    {
        speed = 0;
        state = 3;
        o27__Game.substate = 2;
        o27__Game.miscCount = 30;
        
        with (o27_WitchMad)
            sprite_index = s27_bgWitch;
    }
}
else if (state == 4)
{
    if (y < ((camera_get_view_y(view_get_camera(0)) + 216) - 32))
    {
        with (o27_WitchMad)
            y++;
        
        y++;
    }
    else
    {
        sprite_index = s27_PlayerHappyWalk;
        
        with (o27_WitchMad)
            sprite_index = s27_bgWitchWalk;
        
        o27__Game.substate = 8;
        state = 5;
    }
}
