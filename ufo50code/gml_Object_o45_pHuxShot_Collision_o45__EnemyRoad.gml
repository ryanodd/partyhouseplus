var _hit = other.id;

if (_hit.y > 0 && _hit.x < (camera_get_view_x(view_get_camera(0)) + 384 + 16))
{
    with (_hit)
    {
        if (invincibility == 0 && hp > 0)
        {
            hp -= other.damage;
            
            if (blink == 0)
            {
                blink = 20;
                alarm[11] = 4;
            }
            
            if (hp <= 0)
            {
                var _type = object_index;
                
                with (o45__Game)
                {
                    if (_type == o45_eRoller)
                        scrSfx(soundEnemyDie, 55, false, false);
                    else if (_type == o45_eToad)
                        scrSfx(soundRoadtoadDie, 80, false, false);
                }
                
                if (worth > 0)
                {
                    scr45_GainScore(3, worth, x, y);
                    worth = 0;
                }
            }
        }
    }
    
    scrFX(sFX_HitSmall, 0.5, x, y - z);
    
    for (var i = 0; i < 360; i += 45)
    {
        with (scrFX(sFX_HitSmall, 0.5, x + lengthdir_x(4, i), (y + lengthdir_y(4, i)) - z))
        {
            direction = i;
            speed = 2;
            friction = 0.1;
        }
    }
    
    instance_destroy();
}
