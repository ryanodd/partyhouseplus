if (!instance_exists(o01__Player))
{
    instance_destroy();
}
else if (direction == 90)
{
    if (!instance_place(x, y, o01_PipeVert))
    {
        if (!instance_place(x, y, obj_floor))
        {
            mute(sfx_generate_loop01);
            o01__Player.x = x;
            o01__Player.y = y;
            o01__Player.visible = true;
            o01__Player.pipeTravel = false;
            o01__Player.invincible = false;
            instance_destroy();
        }
        else
        {
            y += 16;
            direction = 270;
        }
    }
}
else if (direction == 270)
{
    if (!instance_place(x, y, o01_PipeVert))
    {
        if (!instance_place(x, y, obj_floor))
        {
            mute(sfx_generate_loop01);
            o01__Player.x = x;
            o01__Player.y = y;
            o01__Player.visible = true;
            o01__Player.pipeTravel = false;
            o01__Player.invincible = false;
            instance_destroy();
        }
        else
        {
            y -= 16;
            direction = 90;
        }
    }
}
