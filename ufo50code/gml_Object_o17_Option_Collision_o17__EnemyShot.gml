with (other)
    instance_destroy();

hp -= 1;

if (blink == 0)
{
    blink = 10;
    alarm[11] = 1;
}

if (hp <= 0)
{
    if (instance_exists(o17_Player))
    {
        if (pos == -1)
            o17_Player.option0 = -1;
        else
            o17_Player.option1 = -1;
        
        var d = instance_create(x, y, o17_Debris);
        d.sprite_index = sprite_index;
        instance_destroy();
    }
}
