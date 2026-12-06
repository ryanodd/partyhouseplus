event_inherited();

if (!active)
    exit;

if (state == 0)
{
    var ufo = collision_circle(x, y, 80, o38_Ufo, 0, 0);
    
    if (verify(ufo))
    {
        visible = true;
        state = 1;
    }
}
else if (state == 1)
{
    if (t++ == 7)
    {
        t = 0;
        
        if (image_index < 3)
            image_index++;
        else
            image_index = 2;
        
        if (step++ == 20)
        {
            if (verify(oPlayer))
            {
                with (o38_Mas)
                    scrSfx(soundFirespriteShoot, 50, false, false);
                
                var dir = round(point_direction(x, y, oPlayer.x, oPlayer.y) / 15) * 15;
                
                for (var i = -3; i <= 3; i += 2)
                {
                    var bul = instance_create(x, y, o38_Bullet06);
                    bul.direction = dir + (10 * i);
                    bul.speed = 0.5;
                }
            }
            
            instance_destroy();
        }
    }
}
