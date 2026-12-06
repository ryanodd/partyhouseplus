if (state == 10)
{
    if (place_meeting(x - 1, y, oEnemy) || place_meeting(x + 1, y, oEnemy))
    {
        instance_destroy();
        exit;
    }
    
    visible = true;
    state = 0;
}
else if (state == 0)
{
    if (collision_rectangle(x, y, x + 15, y + 79, oPlayer, 0, 1))
    {
        with (o38_Mas)
            scrSfx(soundBlockLooseWarn, 50, false, false);
        
        hdist = -2;
        state = 1;
    }
}
else if (state == 1)
{
    if (hdist == -2)
        hdist = 2;
    else if (hdist == 2)
        hdist = 0;
    
    if (t++ == 20)
    {
        var b = instance_create(x, y, o38_BlockLooseDrop);
        b.sprite_index = sprite_index;
        instance_destroy();
    }
}
