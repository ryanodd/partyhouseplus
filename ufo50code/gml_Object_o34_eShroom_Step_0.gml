event_inherited();

if (state == 0)
{
    var p = scr34_playerfind(x, y);
    
    if (p != -1)
    {
        if (abs(p.x - xx) < 80)
        {
            image_speed = 1/3;
            state++;
        }
    }
}
else if (state == 1)
{
    if (t++ >= 60)
    {
        scrSfx(sfx_burst00, 50);
        
        for (var i = 0; i < 8; i++)
        {
            var spore = instance_create(xx, yy, o34_eSpore);
            spore.direction = 45 * i;
            spore.speed = 1.7;
        }
        
        instance_destroy();
    }
}
