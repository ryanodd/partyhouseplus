var ufo = collision_circle(x, y, 38, o38_Ufo, 0, 0);

if (verify(ufo))
{
    if (state == 0)
    {
        with (o38_Mas)
            scrSfx(soundFakewallWake, 50);
        
        state = 1;
        image_index = 1;
    }
    
    udist = point_distance(x, y, ufo.x, ufo.y);
    uang = point_direction(x, y, ufo.x, ufo.y);
    
    if (t++ == 80)
    {
        t = 0;
        var bul = instance_create(ufo.x, ufo.y, o38_Bullet01);
        bul.damageValue = 1;
        bul.visible = false;
    }
}
else
{
    t = 0;
    image_index = 0;
    state = 0;
}

tt = (tt + 1) % 30;
